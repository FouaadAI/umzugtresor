/// Die Version dieser App als Konstante — muss mit `version:` in der
/// `pubspec.yaml` übereinstimmen (ein Test prüft das im Repo-Lauf).
/// Der Update-Service vergleicht gegen diese Werte; es gibt bewusst
/// keinen Package-Info-Plugin-Zugriff dafür.
library;

/// Versionsname (SemVer, ohne Build-Nummer), z. B. '1.4.0'.
const String appVersionName = '1.9.0';

/// Build-Nummer (der Teil hinter dem '+' in der pubspec-Version).
const int appBuildNumber = 12;
