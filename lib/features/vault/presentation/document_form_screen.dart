/// Dokument anlegen/bearbeiten: SAF-Import einer Datei (wird in den
/// App-Ordner kopiert + Hash), Kategorie, Fristen und Erinnerung.
/// Optional kann erkannter Text (OCR) hinterlegt werden — v1 enthält
/// bewusst kein OCR-Modell (siehe docs/SPEC.md, Anhang D); das Feld nimmt
/// Text auf, der z. B. aus einer anderen App eingefügt wird, und macht
/// ihn über die Volltextsuche auffindbar.
library;

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/utils/dates.dart';
import '../application/reminder_sync.dart';
import 'document_kind.dart';
import 'notice_reminders_field.dart';
import 'vault_home_screen.dart';
import '../../../core/utils/user_error.dart';

class DocumentFormScreen extends ConsumerStatefulWidget {
  const DocumentFormScreen({super.key, this.id});

  final String? id;

  @override
  ConsumerState<DocumentFormScreen> createState() => _DocumentFormScreenState();
}

class _DocumentFormScreenState extends ConsumerState<DocumentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _notes = TextEditingController();
  final _ocrText = TextEditingController();
  final _noticeDays = TextEditingController();
  String _category = 'other';
  String _status = 'active';
  String _noticeUnit = 'days';
  DateTime? _contractEnd;
  DateTime? _warrantyUntil;
  DateTime? _guaranteeUntil;
  bool _reminder = false;
  List<CustomReminderDraft> _reminderDrafts = [];
  VaultDocumentRow? _existing;
  String? _filePath;
  String? _fileSha;
  String _mimeType = '';
  int _fileSize = 0;
  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (widget.id == null) {
      // Neue Dokumente starten mit der bisherigen Kündigungstag-Staffel
      // als editierbaren Einträgen (§12, v4).
      _reminderDrafts = defaultNoticeReminderDrafts();
      setState(() => _loaded = true);
      return;
    }
    final dao = ref.read(vaultDaoProvider);
    final existing = await dao.getDocument(widget.id!);
    if (!mounted) return;
    if (existing == null) {
      showMessage(context, 'Dokument nicht gefunden.');
      context.go('/vault');
      return;
    }
    _existing = existing;
    _title.text = existing.title;
    _notes.text = existing.notes;
    _ocrText.text = existing.ocrText ?? '';
    _noticeDays.text = existing.noticePeriodDays?.toString() ?? '';
    _noticeUnit = existing.noticePeriodUnit;
    _category = existing.category;
    _status = existing.status;
    _contractEnd = existing.contractEndDate != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.contractEndDate!)
        : null;
    _warrantyUntil = existing.warrantyUntil != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.warrantyUntil!)
        : null;
    _guaranteeUntil = existing.guaranteeUntil != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.guaranteeUntil!)
        : null;
    _reminder = existing.reminderEnabled;
    // Benutzerdefinierte Erinnerungen laden; hat das Dokument noch
    // keine (Altbestand vor v4), gilt die bisherige Staffel als
    // editierbare Vorbelegung — sie wird beim Speichern persistiert.
    final customs =
        await dao.customRemindersFor(reminderEntityDocument, existing.id);
    _reminderDrafts = customs.isEmpty
        ? defaultNoticeReminderDrafts()
        : [
            for (final c in customs)
              (
                offsetValue: c.offsetValue,
                offsetUnit: c.offsetUnit,
                anchor: c.anchor,
              ),
          ];
    _filePath = existing.filePath;
    _fileSha = existing.fileSha256;
    _mimeType = existing.mimeType;
    _fileSize = existing.fileSizeBytes;
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _ocrText.dispose();
    _noticeDays.dispose();
    super.dispose();
  }

  /// MIME-Typ zur Dateiendung (§10.8). Unbekannte Typen bekommen ''
  /// (Container ohne Inhaltsversprechen), wie bisher bei leerer Endung.
  static String _mimeForExtension(String ext) {
    return switch (ext) {
      'pdf' => 'application/pdf',
      'md' => 'text/markdown',
      'txt' => 'text/plain',
      'docx' =>
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
      'jpg' || 'jpeg' => 'image/jpeg',
      'png' => 'image/png',
      'gif' => 'image/gif',
      'webp' => 'image/webp',
      _ => '',
    };
  }

  Future<void> _importFile({bool anyFile = false}) async {
    final picked = await pickSingleFile(
      allowedExtensions: anyFile
          ? null
          : ['pdf', 'jpg', 'jpeg', 'png', 'md', 'txt', 'docx'],
    );
    if (picked == null) return;
    final source = File(picked);
    // Kein Größenlimit beim Import (Fouaad-Entscheid v1.3): Die Datei
    // bleibt auf dem eigenen Gerät — eine Ablehnung wegen der Größe
    // gibt es nicht.
    final bytes = await source.readAsBytes();
    final mediaStore = ref.read(mediaStoreProvider);
    final ext = p.extension(picked).replaceFirst('.', '').toLowerCase();
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final relPath = mediaStore.mediaRelativePath('doc-$id', ext.isEmpty ? 'bin' : ext);
    await mediaStore.writeAtomic(relPath, bytes);
    setState(() {
      _filePath = relPath;
      _fileSha = sha256.convert(bytes).toString();
      _fileSize = bytes.length;
      _mimeType = _mimeForExtension(ext);
      if (_title.text.trim().isEmpty) {
        _title.text = p.basenameWithoutExtension(picked);
      }
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final dao = ref.read(vaultDaoProvider);
    final noticeDays = int.tryParse(_noticeDays.text.trim());
    try {
      VaultDocumentRow saved;
      if (_existing == null) {
        saved = await dao.addDocument(
          title: _title.text.trim(),
          category: _category,
          filePath: _filePath,
          fileSha256: _fileSha,
          mimeType: _mimeType,
          fileSizeBytes: _fileSize,
          ocrText: _ocrText.text.trim().isEmpty ? null : _ocrText.text.trim(),
          contractEndDate: _contractEnd,
          warrantyUntil: _warrantyUntil,
          guaranteeUntil: _guaranteeUntil,
          noticePeriodDays: noticeDays,
          noticePeriodUnit: _noticeUnit,
          reminderEnabled: _reminder,
          notes: _notes.text.trim(),
        );
      } else {
        // cancelled_at pflegen: beim Wechsel auf „gekündigt" jetzt
        // setzen, bei bereits gekündigten den Zeitpunkt behalten,
        // sonst leeren — gekündigte Verträge erinnern nicht mehr (§12).
        final int? cancelledAt = _status != 'cancelled'
            ? null
            : (_existing!.status == 'cancelled' &&
                    _existing!.cancelledAt != null)
                ? _existing!.cancelledAt
                : DateTime.now().millisecondsSinceEpoch;
        saved = _existing!.copyWith(
          title: _title.text.trim(),
          category: _category,
          status: _status,
          cancelledAt: Value(cancelledAt),
          filePath: Value(_filePath),
          fileSha256: Value(_fileSha),
          mimeType: _mimeType,
          fileSizeBytes: _fileSize,
          ocrText: Value(
              _ocrText.text.trim().isEmpty ? null : _ocrText.text.trim()),
          contractEndDate: Value(_contractEnd?.millisecondsSinceEpoch),
          warrantyUntil: Value(_warrantyUntil?.millisecondsSinceEpoch),
          guaranteeUntil: Value(_guaranteeUntil?.millisecondsSinceEpoch),
          noticePeriodDays: Value(noticeDays),
          noticePeriodUnit: _noticeUnit,
          reminderEnabled: _reminder,
          notes: _notes.text.trim(),
        );
        await dao.updateDocument(saved);
      }
      await ref.read(searchDaoProvider).indexEntity(
            entityType: 'document',
            entityId: saved.id,
            title: saved.title,
            body: '${saved.notes} ${saved.ocrText ?? ''}',
          );
      await dao.replaceCustomReminders(
        entityType: reminderEntityDocument,
        entityId: saved.id,
        entries: _reminderDrafts,
      );
      final granted =
          await ref.read(reminderSyncProvider).syncDocument(saved);
      if (!granted && mounted) {
        showMessage(
          context,
          'Benachrichtigungen sind nicht erlaubt — die Frist bleibt in '
          'der App sichtbar, es kommt aber keine Erinnerung.',
        );
      }
      if (mounted) context.go('/vault');
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Dokument hinzufügen' : 'Dokument'),
        actions: [
          if (_existing != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Löschen',
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: 'Dokument löschen?',
                  message:
                      'Das Dokument „${_existing!.title}“ und seine Datei '
                      'werden aus dem Tresor gelöscht.',
                );
                if (!confirmed) return;
                final path = _existing!.filePath;
                final dao = ref.read(vaultDaoProvider);
                final customs = await dao.customRemindersFor(
                    reminderEntityDocument, _existing!.id);
                await dao.deleteDocument(_existing!.id);
                await dao.deleteCustomRemindersFor(
                    reminderEntityDocument, _existing!.id);
                await ref
                    .read(reminderSyncProvider)
                    .cancelDocumentReminders(_existing!.id, customs);
                await ref
                    .read(searchDaoProvider)
                    .removeEntity(entityType: 'document', entityId: _existing!.id);
                if (path != null) {
                  await ref.read(mediaStoreProvider).deleteFile(path);
                }
                if (context.mounted) context.go('/vault');
              },
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OutlinedButton.icon(
              onPressed: () => _importFile(),
              icon: const Icon(Icons.upload_file_outlined),
              label: Text(_filePath == null
                  ? 'Datei importieren (PDF/Bild/Text/DOCX)'
                  : 'Datei ersetzt: ${_fileSize > 0 ? '${(_fileSize / 1024).toStringAsFixed(0)} KB' : ''}'),
            ),
            TextButton.icon(
              onPressed: () => _importFile(anyFile: true),
              icon: const Icon(Icons.folder_open_outlined),
              label: const Text(
                'Beliebige Datei importieren (nur speichern/teilen)',
              ),
            ),
            if (_existing != null && _filePath != null) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () =>
                        context.go('/vault/doc/${_existing!.id}/view'),
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Anzeigen'),
                  ),
                  if (isEditableText(_existing!))
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.go('/vault/doc/${_existing!.id}/edit'),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Text bearbeiten'),
                    ),
                  if (documentKindOf(_existing!) == DocumentKind.docx)
                    OutlinedButton.icon(
                      onPressed: () => context
                          .go('/vault/doc/${_existing!.id}/docx-edit'),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Word-Text bearbeiten'),
                    ),
                  if (isEditableImage(_existing!))
                    OutlinedButton.icon(
                      onPressed: () => context
                          .go('/vault/doc/${_existing!.id}/image-edit'),
                      icon: const Icon(Icons.image_outlined),
                      label: const Text('Bild bearbeiten'),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Titel *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Bitte Titel eingeben' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Kategorie'),
              items: [
                for (final c in documentCategories)
                  DropdownMenuItem(
                    value: c,
                    child: Text(documentCategoryLabel(c)),
                  ),
              ],
              onChanged: (v) => setState(() => _category = v ?? _category),
            ),
            if (_existing != null) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  helperText:
                      'Gekündigte und archivierte Dokumente lösen keine '
                      'Erinnerungen mehr aus.',
                ),
                items: const [
                  DropdownMenuItem(value: 'active', child: Text('Aktiv')),
                  DropdownMenuItem(
                      value: 'cancelled', child: Text('Gekündigt')),
                  DropdownMenuItem(
                      value: 'archived', child: Text('Archiviert')),
                ],
                onChanged: (v) => setState(() => _status = v ?? _status),
              ),
            ],
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Vertragsende / Ablaufdatum'),
              subtitle: Text(formatDateLabel(_contractEnd)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_contractEnd != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _contractEnd = null),
                    ),
                  const Icon(Icons.calendar_month),
                ],
              ),
              onTap: () async {
                final picked = await pickDate(
                  context,
                  initial: _contractEnd,
                  profile: DateRangeProfile.contract,
                );
                if (picked != null) setState(() => _contractEnd = picked);
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Garantie endet am'),
              subtitle: Text(formatDateLabel(_warrantyUntil)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_warrantyUntil != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _warrantyUntil = null),
                    ),
                  const Icon(Icons.calendar_month),
                ],
              ),
              onTap: () async {
                final picked = await pickDate(
                  context,
                  initial: _warrantyUntil,
                  profile: DateRangeProfile.contract,
                );
                if (picked != null) setState(() => _warrantyUntil = picked);
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Gewährleistung endet am (eigene Angabe)'),
              subtitle: Text(formatDateLabel(_guaranteeUntil)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_guaranteeUntil != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () =>
                          setState(() => _guaranteeUntil = null),
                    ),
                  const Icon(Icons.calendar_month),
                ],
              ),
              onTap: () async {
                final picked = await pickDate(
                  context,
                  initial: _guaranteeUntil,
                  profile: DateRangeProfile.contract,
                );
                if (picked != null) {
                  setState(() => _guaranteeUntil = picked);
                }
              },
            ),
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text(
                'Hinweis: Das Gewährleistungsdatum ist deine eigene '
                'Angabe/Schätzung. Die App kennt die rechtliche Lage '
                'deines Einzelfalls nicht — das ist keine '
                'Rechtsberatung und keine geprüfte Frist.',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _noticeDays,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Kündigungsfrist',
                      helperText:
                          'Vor dem Vertragsende, in der gewählten Einheit.',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 130,
                  child: DropdownButtonFormField<String>(
                    initialValue: _noticeUnit,
                    decoration: const InputDecoration(labelText: 'Einheit'),
                    items: const [
                      DropdownMenuItem(value: 'days', child: Text('Tage')),
                      DropdownMenuItem(
                          value: 'weeks', child: Text('Wochen')),
                      DropdownMenuItem(
                          value: 'months', child: Text('Monate')),
                    ],
                    onChanged: (v) =>
                        setState(() => _noticeUnit = v ?? _noticeUnit),
                  ),
                ),
              ],
            ),
            if (_contractEnd != null &&
                int.tryParse(_noticeDays.text.trim()) != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Kündigung spätestens am: '
                  '${formatDateLabel(noticeDeadline(contractEnd: _contractEnd!, noticePeriodDays: int.parse(_noticeDays.text.trim()), noticePeriodUnit: _noticeUnit))} '
                  '(Vertragsende: ${formatDateLabel(_contractEnd)})',
                ),
              ),
            SwitchListTile(
              value: _reminder,
              onChanged: (v) => setState(() => _reminder = v),
              title: const Text('Erinnerung aktivieren'),
              subtitle: const Text(
                'Lokale Benachrichtigung vor der Frist (Standard 14 und 3 '
                'Tage vorher, in den Einstellungen änderbar). Gilt mit '
                'denselben Vorläufen auch für das Garantie- und das '
                'Gewährleistungsdatum.',
              ),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 12),
            NoticeRemindersField(
              reminders: _reminderDrafts,
              noticeDeadlineDate: _contractEnd != null &&
                      int.tryParse(_noticeDays.text.trim()) != null
                  ? noticeDeadline(
                      contractEnd: _contractEnd!,
                      noticePeriodDays: int.parse(_noticeDays.text.trim()),
                      noticePeriodUnit: _noticeUnit,
                    )
                  : null,
              contractEndDate: _contractEnd,
              onChanged: (v) => setState(() => _reminderDrafts = v),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notizen'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ocrText,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Erkannter Text (optional)',
                helperText:
                    'Text aus dem Dokument hier einfügen, damit die '
                    'Volltextsuche ihn findet. Automatische Texterkennung '
                    '(OCR) folgt in einer späteren Version — sie braucht '
                    'ein mitgeliefertes Modell, weil die App für solche '
                    'Funktionen kein Internet nutzt.',
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Speichern …' : 'Speichern'),
            ),
          ],
        ),
      ),
    );
  }
}
