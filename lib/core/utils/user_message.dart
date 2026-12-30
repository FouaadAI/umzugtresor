/// Lokalisierbare Nutzer-Meldungen (Spezifikation §10.20): Services
/// werfen [UserMessageException] mit einem ARB-Schlüssel statt eines
/// fertigen deutschen Texts; die UI löst den Schlüssel über
/// [resolveUserMessage] in der aktiven Sprache auf. Diese Datei hängt
/// bewusst nur an den generierten Lokalisierungen, damit auch tiefe
/// Schichten (PDF-/Datenbank-Code) sie ohne Zyklen nutzen können.
library;

import '../../l10n/generated/app_localizations.dart';
import '../../l10n/generated/app_localizations_de.dart';

/// Ausnahme mit lokalisierbarem Meldungsschlüssel statt fertigem Text
/// (§10.20): Validierungs- und Fachfehler der Service-Schicht werfen
/// diese Ausnahme; [userErrorText] löst den Schlüssel in der aktiven
/// UI-Sprache auf. [key] ist ein ARB-Schlüssel (Präfix `err`), [args]
/// die benannten Platzhalterwerte.
class UserMessageException implements Exception {
  const UserMessageException(this.key, {this.args = const {}});

  final String key;
  final Map<String, Object> args;

  @override
  String toString() => 'UserMessageException($key)';
}

/// Löst einen Fehler-Meldungsschlüssel in der gegebenen Sprache auf.
/// Unbekannte Schlüssel fallen auf den generischen Fehlertext zurück.
String resolveUserMessage(
  AppLocalizations l10n,
  String key, [
  Map<String, Object> args = const {},
]) {
  String s(String name) => args[name]?.toString() ?? '';
  int i(String name) => (args[name] as num?)?.toInt() ?? 0;
  switch (key) {
    case 'errPasswordTooShort':
      return l10n.errPasswordTooShort;
    case 'errSelectArea':
      return l10n.errSelectArea;
    case 'errVaultAuth':
      return l10n.errVaultAuth;
    case 'errBackupFromNewerVersion':
      return l10n.errBackupFromNewerVersion(
        i('backupVersion'),
        i('supportedVersion'),
      );
    case 'errVaultHeaderDamaged':
      return l10n.errVaultHeaderDamaged;
    case 'errVaultFileTooShort':
      return l10n.errVaultFileTooShort;
    case 'errVaultInvalidFile':
      return l10n.errVaultInvalidFile;
    case 'errVaultContentDamaged':
      return l10n.errVaultContentDamaged;
    case 'errVaultUnknownKdf':
      return l10n.errVaultUnknownKdf(s('kdfType'));
    case 'errVaultUnknownFormatVersion':
      return l10n.errVaultUnknownFormatVersion(i('version'));
    case 'errVaultChecksumMismatch':
      return l10n.errVaultChecksumMismatch;
    case 'errImageUnreadable':
      return l10n.errImageUnreadable;
    case 'errCropEmpty':
      return l10n.errCropEmpty;
    case 'errDocxInvalidZip':
      return l10n.errDocxInvalidZip;
    case 'errDocxMissingEntry':
      return l10n.errDocxMissingEntry(s('entry'));
    case 'errDocxUnreadable':
      return l10n.errDocxUnreadable;
    case 'errDocxParagraphMissing':
      return l10n.errDocxParagraphMissing(i('index'), i('total'));
    case 'errDocxValidationCountChanged':
      return l10n.errDocxValidationCountChanged;
    case 'errDocxValidationParagraph':
      return l10n.errDocxValidationParagraph(i('index'));
    case 'errMergeMinTwo':
      return l10n.errMergeMinTwo;
    case 'errNoRedactAreas':
      return l10n.errNoRedactAreas;
    case 'errSignatureNameRequired':
      return l10n.errSignatureNameRequired;
    case 'errFontSizePositive':
      return l10n.errFontSizePositive;
    case 'errSelectObjects':
      return l10n.errSelectObjects;
    case 'errElementSizeInvalid':
      return l10n.errElementSizeInvalid;
    case 'errElementOutsidePage':
      return l10n.errElementOutsidePage;
    case 'errPageSizeInvalid':
      return l10n.errPageSizeInvalid;
    case 'errImageAspectInvalid':
      return l10n.errImageAspectInvalid;
    case 'errNoPagesToMerge':
      return l10n.errNoPagesToMerge;
    case 'errLinkDocumentsMissing':
      return l10n.errLinkDocumentsMissing;
    case 'errHandoverNotSigned':
      return l10n.errHandoverNotSigned;
    case 'errIntegrityCheckFailed':
      return l10n.errIntegrityCheckFailed(i('count'));
    case 'errLinkSelfReference':
      return l10n.errLinkSelfReference;
    case 'errLinkUnknownRelation':
      return l10n.errLinkUnknownRelation;
    case 'errLinkDuplicate':
      return l10n.errLinkDuplicate;
    case 'errLinkCycle':
      return l10n.errLinkCycle;
    case 'errCsvUnclosedQuote':
      return l10n.errCsvUnclosedQuote;
    case 'errTextOddUtf16Length':
      return l10n.errTextOddUtf16Length;
    case 'errZipInvalid':
      return l10n.errZipInvalid;
    case 'errZipTooManyEntries':
      return l10n.errZipTooManyEntries;
    case 'errZipUnsafeName':
      return l10n.errZipUnsafeName;
    case 'errZipEntryTooLarge':
      return l10n.errZipEntryTooLarge;
    case 'errZipTooLarge':
      return l10n.errZipTooLarge;
    case 'errZipSuspiciousRatio':
      return l10n.errZipSuspiciousRatio;
    default:
      return l10n.commonGenericError;
  }
}

/// Schlüsselbasierte Meldung, wenn die Ausnahme einen Schlüssel trägt
/// (§10.20); sonst der mitgeführte (deutsche) Meldungstext — das ist
/// der Bestandspfad für noch nicht umgestellte Wurfstellen.
String keyedOrRawMessage(
  AppLocalizations? l10n,
  String? messageKey,
  Map<String, Object> messageArgs,
  String rawMessage,
) {
  if (messageKey != null) {
    return resolveUserMessage(
      l10n ?? AppLocalizationsDe(),
      messageKey,
      messageArgs,
    );
  }
  return rawMessage;
}

