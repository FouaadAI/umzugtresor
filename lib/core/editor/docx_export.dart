/// DOCX-Export für `.utdoc`-Dokumente (Paket F, [DocumentExportPort]).
///
/// Eigener WordprocessingML-Schreiber auf `archive` (ZIP) und `xml` —
/// kein Fremd-Generator. Erzeugt ein vollständiges, von Word und
/// LibreOffice lesbares Paket: document.xml mit Absätzen, Läufen
/// (fett/kursiv/unterstrichen/durchgestrichen, Farbe, Größe, Schrift,
/// Hoch-/Tiefstellung, Links als echte Hyperlinks), Überschriften
/// über styles.xml, echte Listen über numbering.xml (Aufzählung und
/// Nummerierung, je Gruppe neu beginnend; Checkbox-Listen als
/// ☑-/☐-Absätze), Tabellen als `w:tbl` mit Kopfzeilen-Schattierung
/// und Bilder als eingebettete Medien mit DrawingML-Verweis.
///
/// Zellen der eigenen [TableBlock]-Tabellen tragen nur Text (Modell-
/// Entscheidung im Vertrag) — Kopfzellen werden fett und schattiert.
library;

import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:image/image.dart' as img;
import 'package:xml/xml.dart';

import '../contracts/editor/editor_ports.dart';
import '../contracts/editor/rich_document.dart';
import 'export_common.dart';

class UtdocDocxExport implements DocumentExportPort {
  const UtdocDocxExport({this.imageResolver});

  /// Bild-Bytes zum MediaStore-Pfad (für eingebettete Bilder).
  final UtdocImageBytesResolver? imageResolver;

  @override
  DocumentExportFormat get format => DocumentExportFormat.docx;

  @override
  String suggestedBaseName(RichDocument document) =>
      utdocSuggestedBaseName(document);

  @override
  Future<List<int>> export(
    RichDocument document, {
    DocumentExportOptions options = const DocumentExportOptions(),
  }) async {
    final state = _DocxState();
    // Bilder vorab auflösen: Ein fehlendes Bild bricht den Export mit
    // verständlicher Meldung ab, statt still zu fehlen.
    for (final block in document.imageBlocks) {
      state.images.add(await _resolveImage(block));
    }
    final documentXml = _buildDocumentXml(document, options, state);
    final numberingXml = _buildNumberingXml(state.orderedGroups);
    final relsXml = _buildDocumentRels(state);

    final archive = Archive()
      ..addFile(
        ArchiveFile.string('[Content_Types].xml', _contentTypesXml),
      )
      ..addFile(ArchiveFile.string('_rels/.rels', _rootRelsXml))
      ..addFile(ArchiveFile.string('word/document.xml', documentXml))
      ..addFile(ArchiveFile.string('word/styles.xml', _stylesXml))
      ..addFile(ArchiveFile.string('word/numbering.xml', numberingXml))
      ..addFile(ArchiveFile.string('word/_rels/document.xml.rels', relsXml));
    for (var i = 0; i < state.images.length; i++) {
      final image = state.images[i];
      archive.addFile(
        ArchiveFile('word/media/image${i + 1}.${image.extension}',
            image.bytes.length, image.bytes),
      );
    }
    final encoded = ZipEncoder().encode(archive);
    return Uint8List.fromList(encoded);
  }

  Future<_DocxImage> _resolveImage(ImageBlock block) async {
    final resolver = imageResolver;
    if (resolver == null) {
      throw StateError(
        'Bild „${block.relativePath}" kann ohne Bildquelle nicht '
        'exportiert werden.',
      );
    }
    final bytes = await resolver(block.relativePath);
    if (bytes == null) {
      throw StateError(
        'Die Bilddatei „${block.relativePath}" fehlt im App-Ordner.',
      );
    }
    var outBytes = bytes;
    var extension = block.relativePath.split('.').last.toLowerCase();
    if (!const {'png', 'jpg', 'jpeg', 'gif', 'bmp'}.contains(extension)) {
      // Word kennt z. B. kein WebP: in PNG umwandeln (image-Paket).
      final decoded = img.decodeImage(Uint8List.fromList(bytes));
      if (decoded == null) {
        throw StateError(
          'Das Bild „${block.relativePath}" ist nicht lesbar.',
        );
      }
      outBytes = img.encodePng(decoded);
      extension = 'png';
    }
    var width = block.width;
    var height = block.height;
    if (width == null || height == null) {
      final decoded = img.decodeImage(Uint8List.fromList(outBytes));
      if (decoded != null) {
        width ??= decoded.width;
        height ??= decoded.height;
      }
    }
    return _DocxImage(
      bytes: outBytes,
      extension: extension == 'jpeg' ? 'jpg' : extension,
      widthPx: width ?? 480,
      heightPx: height ?? 320,
    );
  }

  // ------------------------------------------------------------ document

  String _buildDocumentXml(
    RichDocument document,
    DocumentExportOptions options,
    _DocxState state,
  ) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8" standalone="yes"');
    builder.element(
      'w:document',
      attributes: {
        'xmlns:w':
            'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
        'xmlns:r':
            'http://schemas.openxmlformats.org/officeDocument/2006/relationships',
        'xmlns:wp':
            'http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing',
        'xmlns:a': 'http://schemas.openxmlformats.org/drawingml/2006/main',
        'xmlns:pic':
            'http://schemas.openxmlformats.org/drawingml/2006/picture',
      },
      nest: () {
        builder.element('w:body', nest: () {
          if (options.includeTitle && document.title.trim().isNotEmpty) {
            _paragraph(
              builder,
              style: 'Title',
              runs: [TextRun(document.title.trim(), const {'bold': true})],
              state: state,
            );
          }
          var imageIndex = 0;
          for (final block in document.blocks) {
            if (block is TextBlock) {
              _textBlock(builder, block, state);
            } else if (block is TableBlock) {
              state.resetOrdered();
              _table(builder, block);
            } else if (block is ImageBlock) {
              state.resetOrdered();
              _imageParagraph(builder, state.images[imageIndex], imageIndex);
              imageIndex++;
            }
          }
          _sectionProperties(builder, options.pageSize);
        });
      },
    );
    return builder.buildDocument().toXmlString(pretty: false);
  }

  void _textBlock(XmlBuilder builder, TextBlock block, _DocxState state) {
    // Jede Block-Art außer nummerierten Listenpunkten beendet eine
    // laufende Nummerierungs-Gruppe.
    if (utdocListKind(block) != 'ordered') state.resetOrdered();
    final attrs = block.blockAttributes;
    if (attrs['code-block'] == true) {
      _paragraph(
        builder,
        shading: 'F2F2F2',
        runs: [TextRun(block.text)],
        mono: true,
        state: state,
      );
      return;
    }
    final header = utdocHeaderLevel(block);
    if (header != null) {
      _paragraph(
        builder,
        style: 'Heading$header',
        runs: block.inlineRuns,
        state: state,
      );
      return;
    }
    final kind = utdocListKind(block);
    if (kind != null) {
      if (kind == 'checked' || kind == 'unchecked') {
        final prefix = kind == 'checked' ? '☑ ' : '☐ ';
        _paragraph(
          builder,
          indent: utdocIndentLevel(block),
          runs: [TextRun(prefix), ...block.inlineRuns],
          state: state,
        );
      } else {
        final numId = kind == 'bullet'
            ? 1
            : state.nextOrderedNumId();
        _paragraph(
          builder,
          numId: numId,
          indent: utdocIndentLevel(block),
          runs: block.inlineRuns,
          state: state,
        );
      }
      return;
    }
    if (attrs['blockquote'] == true) {
      _paragraph(
        builder,
        style: 'Quote',
        runs: block.inlineRuns,
        state: state,
      );
      return;
    }
    _paragraph(
      builder,
      align: attrs['align'],
      rtl: attrs['direction'] == 'rtl',
      indent: utdocIndentLevel(block),
      runs: block.inlineRuns,
      state: state,
    );
  }

  void _paragraph(
    XmlBuilder builder, {
    String? style,
    String? align,
    bool rtl = false,
    int indent = 0,
    int? numId,
    String? shading,
    bool mono = false,
    required List<TextRun> runs,
    required _DocxState state,
  }) {
    builder.element('w:p', nest: () {
      final hasProps =
          style != null ||
          align != null ||
          rtl ||
          indent > 0 ||
          numId != null ||
          shading != null;
      if (hasProps) {
        builder.element('w:pPr', nest: () {
          if (style != null) {
            builder.element('w:pStyle', attributes: {'w:val': style});
          }
          if (numId != null) {
            builder.element('w:numPr', nest: () {
              builder.element('w:ilvl', attributes: {'w:val': '0'});
              builder.element('w:numId', attributes: {'w:val': '$numId'});
            });
          }
          if (shading != null) {
            builder.element(
              'w:shd',
              attributes: {'w:val': 'clear', 'w:fill': shading},
            );
          }
          if (indent > 0) {
            builder.element(
              'w:ind',
              attributes: {'w:left': '${indent * 720}'},
            );
          }
          if (rtl) builder.element('w:bidi');
          final jc = switch (align) {
            'center' => 'center',
            'right' => 'right',
            'justify' => 'both',
            _ => rtl ? 'right' : null,
          };
          if (jc != null) {
            builder.element('w:jc', attributes: {'w:val': jc});
          }
        });
      }
      for (final run in runs) {
        _run(builder, run, state: state, mono: mono);
      }
    });
  }

  void _run(
    XmlBuilder builder,
    TextRun run, {
    required _DocxState state,
    bool mono = false,
  }) {
    final link = run.attributes['link'];
    final isLink = link is String && link.isNotEmpty;
    if (isLink) {
      builder.element(
        'w:hyperlink',
        attributes: {'r:id': state.hyperlinkRelId(link)},
        nest: () => _runContent(builder, run, mono: mono, isLink: true),
      );
    } else {
      _runContent(builder, run, mono: mono, isLink: false);
    }
  }

  void _runContent(
    XmlBuilder builder,
    TextRun run, {
    required bool mono,
    required bool isLink,
  }) {
    final attrs = run.attributes;
    builder.element('w:r', nest: () {
      builder.element('w:rPr', nest: () {
        final font = mono || attrs['code'] == true
            ? 'Consolas'
            : switch (attrs['font']) {
                'serif' => 'Georgia',
                'monospace' => 'Consolas',
                _ => 'Calibri',
              };
        builder.element(
          'w:rFonts',
          attributes: {'w:ascii': font, 'w:hAnsi': font},
        );
        if (attrs['bold'] == true) builder.element('w:b');
        if (attrs['italic'] == true) builder.element('w:i');
        if (attrs['underline'] == true) {
          builder.element('w:u', attributes: {'w:val': 'single'});
        }
        if (attrs['strike'] == true) builder.element('w:strike');
        final color =
            normalizeHexColor(attrs['color']) ?? (isLink ? '0563c1' : null);
        if (color != null) {
          builder.element('w:color', attributes: {'w:val': color});
        }
        final background = normalizeHexColor(attrs['background']);
        if (background != null) {
          builder.element(
            'w:shd',
            attributes: {'w:val': 'clear', 'w:fill': background},
          );
        }
        final size = utdocFontSizePoints(attrs['size']);
        if (attrs['size'] != null || mono || attrs['code'] == true) {
          final halfPoints = (size * 2).round();
          builder.element('w:sz', attributes: {'w:val': '$halfPoints'});
          builder.element('w:szCs', attributes: {'w:val': '$halfPoints'});
        }
        if (attrs['script'] == 'super') {
          builder.element(
            'w:vertAlign',
            attributes: {'w:val': 'superscript'},
          );
        } else if (attrs['script'] == 'sub') {
          builder.element('w:vertAlign', attributes: {'w:val': 'subscript'});
        }
      });
      builder.element('w:t', nest: () {
        builder.attribute('xml:space', 'preserve');
        builder.text(run.text);
      });
    });
  }

  void _table(XmlBuilder builder, TableBlock table) {
    final gridWidth = 9360 ~/ table.columnCount;
    builder.element('w:tbl', nest: () {
      builder.element('w:tblPr', nest: () {
        builder.element(
          'w:tblW',
          attributes: {'w:w': '5000', 'w:type': 'pct'},
        );
        builder.element('w:tblBorders', nest: () {
          for (final side in [
            'top',
            'left',
            'bottom',
            'right',
            'insideH',
            'insideV',
          ]) {
            builder.element(
              'w:$side',
              attributes: {
                'w:val': 'single',
                'w:sz': '4',
                'w:space': '0',
                'w:color': 'BFBFBF',
              },
            );
          }
        });
      });
      builder.element('w:tblGrid', nest: () {
        for (var i = 0; i < table.columnCount; i++) {
          builder.element(
            'w:gridCol',
            attributes: {'w:w': '$gridWidth'},
          );
        }
      });
      for (var r = 0; r < table.rows.length; r++) {
        final row = table.rows[r];
        builder.element('w:tr', nest: () {
          for (final cell in row) {
            builder.element('w:tc', nest: () {
              builder.element('w:tcPr', nest: () {
                builder.element(
                  'w:tcW',
                  attributes: {'w:w': '$gridWidth', 'w:type': 'dxa'},
                );
                if (cell.header) {
                  builder.element(
                    'w:shd',
                    attributes: {'w:val': 'clear', 'w:fill': 'D9D9D9'},
                  );
                }
              });
              builder.element('w:p', nest: () {
                if (cell.text.isNotEmpty) {
                  _runContent(
                    builder,
                    TextRun(
                      cell.text,
                      cell.header ? const {'bold': true} : const {},
                    ),
                    mono: false,
                    isLink: false,
                  );
                }
              });
            });
          }
        });
      }
    });
    // Nach einer Tabelle braucht Word einen Leerabsatz.
    builder.element('w:p');
  }

  void _imageParagraph(XmlBuilder builder, _DocxImage image, int index) {
    // Verfügbare Breite: Seitenbreite minus Ränder (A4 als Maßstab,
    // 6,69 Zoll); größere Bilder werden proportional verkleinert.
    const maxWidthEmu = 6110000;
    var cx = image.widthPx * 9525;
    var cy = image.heightPx * 9525;
    if (cx > maxWidthEmu) {
      cy = (cy * maxWidthEmu) ~/ cx;
      cx = maxWidthEmu;
    }
    final relId = 'rIdImg${index + 1}';
    final name = 'image${index + 1}.${image.extension}';
    builder.element('w:p', nest: () {
      builder.element('w:r', nest: () {
        builder.element('w:drawing', nest: () {
          builder.element(
            'wp:inline',
            attributes: {
              'distT': '0',
              'distB': '0',
              'distL': '0',
              'distR': '0',
            },
            nest: () {
              builder.element(
                'wp:extent',
                attributes: {'cx': '$cx', 'cy': '$cy'},
              );
              builder.element(
                'wp:effectExtent',
                attributes: {'l': '0', 't': '0', 'r': '0', 'b': '0'},
              );
              builder.element(
                'wp:docPr',
                attributes: {'id': '${index + 1}', 'name': name},
              );
              builder.element('a:graphic', nest: () {
                builder.element(
                  'a:graphicData',
                  attributes: {
                    'uri':
                        'http://schemas.openxmlformats.org/drawingml/2006/picture',
                  },
                  nest: () {
                    builder.element('pic:pic', nest: () {
                      builder.element('pic:nvPicPr', nest: () {
                        builder.element(
                          'pic:cNvPr',
                          attributes: {'id': '0', 'name': name},
                        );
                        builder.element('pic:cNvPicPr');
                      });
                      builder.element('pic:blipFill', nest: () {
                        builder.element(
                          'a:blip',
                          attributes: {'r:embed': relId},
                        );
                        builder.element('a:stretch', nest: () {
                          builder.element('a:fillRect');
                        });
                      });
                      builder.element('pic:spPr', nest: () {
                        builder.element('a:xfrm', nest: () {
                          builder.element(
                            'a:off',
                            attributes: {'x': '0', 'y': '0'},
                          );
                          builder.element(
                            'a:ext',
                            attributes: {'cx': '$cx', 'cy': '$cy'},
                          );
                        });
                        builder.element(
                          'a:prstGeom',
                          attributes: {'prst': 'rect'},
                          nest: () {
                            builder.element('a:avLst');
                          },
                        );
                      });
                    });
                  },
                );
              });
            },
          );
        });
      });
    });
  }

  void _sectionProperties(XmlBuilder builder, DocumentPageSize pageSize) {
    final (width, height) = switch (pageSize) {
      DocumentPageSize.a4 => (11906, 16838),
      DocumentPageSize.a5 => (8391, 11906),
      DocumentPageSize.letter => (12240, 15840),
    };
    builder.element('w:sectPr', nest: () {
      builder.element(
        'w:pgSz',
        attributes: {'w:w': '$width', 'w:h': '$height'},
      );
      builder.element(
        'w:pgMar',
        attributes: {
          'w:top': '1134',
          'w:right': '1134',
          'w:bottom': '1134',
          'w:left': '1134',
          'w:header': '708',
          'w:footer': '708',
          'w:gutter': '0',
        },
      );
    });
  }

  // ------------------------------------------------------- statische Teile

  String _buildNumberingXml(int orderedGroups) {
    final buffer = StringBuffer()
      ..write('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
      ..write(
        '<w:numbering xmlns:w="http://schemas.openxmlformats.org/'
        'wordprocessingml/2006/main">',
      )
      // abstractNum 0: Aufzählung.
      ..write(
        '<w:abstractNum w:abstractNumId="0"><w:lvl w:ilvl="0">'
        '<w:start w:val="1"/><w:numFmt w:val="bullet"/>'
        '<w:lvlText w:val="•"/><w:lvlJc w:val="left"/>'
        '<w:pPr><w:ind w:left="720" w:hanging="360"/></w:pPr>'
        '</w:lvl></w:abstractNum>',
      )
      // abstractNum 1: Dezimal-Nummerierung.
      ..write(
        '<w:abstractNum w:abstractNumId="1"><w:lvl w:ilvl="0">'
        '<w:start w:val="1"/><w:numFmt w:val="decimal"/>'
        '<w:lvlText w:val="%1."/><w:lvlJc w:val="left"/>'
        '<w:pPr><w:ind w:left="720" w:hanging="360"/></w:pPr>'
        '</w:lvl></w:abstractNum>',
      )
      ..write('<w:num w:numId="1"><w:abstractNumId w:val="0"/></w:num>');
    for (var i = 0; i < orderedGroups; i++) {
      buffer.write(
        '<w:num w:numId="${i + 2}"><w:abstractNumId w:val="1"/></w:num>',
      );
    }
    buffer.write('</w:numbering>');
    return buffer.toString();
  }

  String _buildDocumentRels(_DocxState state) {
    final buffer = StringBuffer()
      ..write('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
      ..write(
        '<Relationships xmlns="http://schemas.openxmlformats.org/'
        'package/2006/relationships">',
      )
      ..write(
        '<Relationship Id="rIdStyles" Type="http://schemas.openxmlformats'
        '.org/officeDocument/2006/relationships/styles" '
        'Target="styles.xml"/>',
      )
      ..write(
        '<Relationship Id="rIdNumbering" Type="http://schemas.openxml'
        'formats.org/officeDocument/2006/relationships/numbering" '
        'Target="numbering.xml"/>',
      );
    for (var i = 0; i < state.images.length; i++) {
      buffer.write(
        '<Relationship Id="rIdImg${i + 1}" Type="http://schemas.openxml'
        'formats.org/officeDocument/2006/relationships/image" '
        'Target="media/image${i + 1}.${state.images[i].extension}"/>',
      );
    }
    state.hyperlinkRels.forEach((url, relId) {
      buffer.write(
        '<Relationship Id="$relId" Type="http://schemas.openxmlformats'
        '.org/officeDocument/2006/relationships/hyperlink" '
        'Target="${_escapeAttribute(url)}" TargetMode="External"/>',
      );
    });
    buffer.write('</Relationships>');
    return buffer.toString();
  }

  String _escapeAttribute(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('"', '&quot;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');

  static const String _contentTypesXml =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/'
      'content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxml'
      'formats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Default Extension="png" ContentType="image/png"/>'
      '<Default Extension="jpg" ContentType="image/jpeg"/>'
      '<Default Extension="jpeg" ContentType="image/jpeg"/>'
      '<Default Extension="gif" ContentType="image/gif"/>'
      '<Default Extension="bmp" ContentType="image/bmp"/>'
      '<Override PartName="/word/document.xml" ContentType="application'
      '/vnd.openxmlformats-officedocument.wordprocessingml.document.'
      'main+xml"/>'
      '<Override PartName="/word/styles.xml" ContentType="application/'
      'vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/>'
      '<Override PartName="/word/numbering.xml" ContentType="application'
      '/vnd.openxmlformats-officedocument.wordprocessingml.numbering+xml"/>'
      '</Types>';

  static const String _rootRelsXml =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/'
      '2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/'
      'officeDocument/2006/relationships/officeDocument" '
      'Target="word/document.xml"/>'
      '</Relationships>';

  static const String _stylesXml =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:styles xmlns:w="http://schemas.openxmlformats.org/'
      'wordprocessingml/2006/main">'
      '<w:docDefaults><w:rPrDefault><w:rPr>'
      '<w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:cs="Calibri"/>'
      '<w:sz w:val="22"/><w:szCs w:val="22"/>'
      '</w:rPr></w:rPrDefault>'
      '<w:pPrDefault><w:pPr><w:spacing w:after="120"/></w:pPr>'
      '</w:pPrDefault></w:docDefaults>'
      '<w:style w:type="paragraph" w:default="1" w:styleId="Normal">'
      '<w:name w:val="Normal"/><w:qFormat/></w:style>'
      '<w:style w:type="paragraph" w:styleId="Title">'
      '<w:name w:val="Title"/><w:basedOn w:val="Normal"/>'
      '<w:next w:val="Normal"/><w:qFormat/>'
      '<w:pPr><w:spacing w:after="300"/></w:pPr>'
      '<w:rPr><w:b/><w:sz w:val="40"/><w:szCs w:val="40"/>'
      '<w:color w:val="223748"/></w:rPr></w:style>'
      '<w:style w:type="paragraph" w:styleId="Heading1">'
      '<w:name w:val="heading 1"/><w:basedOn w:val="Normal"/>'
      '<w:next w:val="Normal"/><w:qFormat/>'
      '<w:pPr><w:keepNext/><w:spacing w:before="240" w:after="120"/>'
      '<w:outlineLvl w:val="0"/></w:pPr>'
      '<w:rPr><w:b/><w:sz w:val="32"/><w:szCs w:val="32"/></w:rPr>'
      '</w:style>'
      '<w:style w:type="paragraph" w:styleId="Heading2">'
      '<w:name w:val="heading 2"/><w:basedOn w:val="Normal"/>'
      '<w:next w:val="Normal"/><w:qFormat/>'
      '<w:pPr><w:keepNext/><w:spacing w:before="200" w:after="100"/>'
      '<w:outlineLvl w:val="1"/></w:pPr>'
      '<w:rPr><w:b/><w:sz w:val="28"/><w:szCs w:val="28"/></w:rPr>'
      '</w:style>'
      '<w:style w:type="paragraph" w:styleId="Heading3">'
      '<w:name w:val="heading 3"/><w:basedOn w:val="Normal"/>'
      '<w:next w:val="Normal"/><w:qFormat/>'
      '<w:pPr><w:keepNext/><w:spacing w:before="160" w:after="80"/>'
      '<w:outlineLvl w:val="2"/></w:pPr>'
      '<w:rPr><w:b/><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr>'
      '</w:style>'
      '<w:style w:type="paragraph" w:styleId="Quote">'
      '<w:name w:val="Quote"/><w:basedOn w:val="Normal"/>'
      '<w:next w:val="Normal"/><w:qFormat/>'
      '<w:pPr><w:ind w:left="720"/></w:pPr>'
      '<w:rPr><w:i/><w:color w:val="595959"/></w:rPr></w:style>'
      '</w:styles>';
}

/// Aufgelöstes Bild für den DOCX-Bau.
class _DocxImage {
  const _DocxImage({
    required this.bytes,
    required this.extension,
    required this.widthPx,
    required this.heightPx,
  });

  final List<int> bytes;
  final String extension;
  final int widthPx;
  final int heightPx;
}

/// Laufzeit-Zustand des DOCX-Baus (Nummerierungs-Gruppen, Hyperlinks).
class _DocxState {
  final List<_DocxImage> images = [];
  final Map<String, String> hyperlinkRels = {};
  int orderedGroups = 0;
  bool _inOrderedGroup = false;

  /// Nächste numId für einen nummerierten Listenpunkt; beginnt je
  /// zusammenhängender Gruppe eine neue Nummerierung.
  int nextOrderedNumId() {
    if (!_inOrderedGroup) {
      orderedGroups++;
      _inOrderedGroup = true;
    }
    return orderedGroups + 1; // numId 1 ist die Aufzählung.
  }

  void resetOrdered() => _inOrderedGroup = false;

  String hyperlinkRelId(String url) {
    return hyperlinkRels.putIfAbsent(
      url,
      () => 'rIdLink${hyperlinkRels.length + 1}',
    );
  }
}
