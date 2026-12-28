/// Seed-Daten (Spezifikation Anhang A/B): Umzugscheckliste mit Offsets
/// relativ zum Umzugstag und Standardräume. Der Seed ist Code, wird einmal
/// je Umzug/Übergabe eingefügt und gehört danach dem Nutzer (änder- und
/// löschbar, kein Re-Seed bei App-Updates, Spezifikation §6.5).
///
/// Seit v2.0.0 (§10.20) führen die Tabellen nur noch l10n-Schlüssel; der
/// Text wird beim Einfügen über [seedText] in der aktuell gewählten
/// Sprache aufgelöst. Bereits eingefügte Einträge bleiben unverändert.
library;

/// Ein Checklisten-Vorlageneintrag.
class ChecklistTemplateItem {
  const ChecklistTemplateItem({
    required this.daysOffset,
    required this.category,
    required this.titleKey,
    this.descriptionKey,
  });

  final int daysOffset;

  /// admin | contracts | home | finance | other
  final String category;

  /// l10n-Schlüssel des Titels (siehe tool/l10n, Präfix seedItem).
  final String titleKey;

  /// l10n-Schlüssel der Beschreibung, falls vorhanden.
  final String? descriptionKey;
}

/// Umzugscheckliste (Anhang A). Fristen sind Orientierung und örtlich
/// zu prüfen — die App gibt keine Rechtsgarantie (Spezifikation §18.3).
const List<ChecklistTemplateItem> checklistTemplate = [
  ChecklistTemplateItem(
    daysOffset: -90,
    category: 'contracts',
    titleKey: 'seedItemLeaseSigned',
  ),
  ChecklistTemplateItem(
    daysOffset: -90,
    category: 'admin',
    titleKey: 'seedItemTerminateOld',
    descriptionKey: 'seedItemTerminateOldDesc',
  ),
  ChecklistTemplateItem(
    daysOffset: -60,
    category: 'contracts',
    titleKey: 'seedItemMovers',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'contracts',
    titleKey: 'seedItemUtilities',
    descriptionKey: 'seedItemUtilitiesDesc',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'contracts',
    titleKey: 'seedItemInternet',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'admin',
    titleKey: 'seedItemMailForwarding',
  ),
  ChecklistTemplateItem(
    daysOffset: -21,
    category: 'home',
    titleKey: 'seedItemPackingSupplies',
  ),
  ChecklistTemplateItem(
    daysOffset: -14,
    category: 'admin',
    titleKey: 'seedItemNotifyAddress',
  ),
  ChecklistTemplateItem(
    daysOffset: -14,
    category: 'finance',
    titleKey: 'seedItemStandingOrders',
  ),
  ChecklistTemplateItem(
    daysOffset: -7,
    category: 'home',
    titleKey: 'seedItemKeyHandoverDates',
  ),
  ChecklistTemplateItem(
    daysOffset: -7,
    category: 'home',
    titleKey: 'seedItemDefrostFridge',
  ),
  ChecklistTemplateItem(
    daysOffset: -1,
    category: 'home',
    titleKey: 'seedItemMeterPhotos',
    descriptionKey: 'seedItemMeterPhotosDesc',
  ),
  ChecklistTemplateItem(
    daysOffset: 0,
    category: 'home',
    titleKey: 'seedItemMovingDay',
  ),
  ChecklistTemplateItem(
    daysOffset: 0,
    category: 'home',
    titleKey: 'seedItemHandoverProtocol',
  ),
  ChecklistTemplateItem(
    daysOffset: 3,
    category: 'home',
    titleKey: 'seedItemNamePlates',
  ),
  ChecklistTemplateItem(
    daysOffset: 7,
    category: 'admin',
    titleKey: 'seedItemRegistration',
    descriptionKey: 'seedItemRegistrationDesc',
  ),
  ChecklistTemplateItem(
    daysOffset: 7,
    category: 'admin',
    titleKey: 'seedItemBroadcastFee',
  ),
  ChecklistTemplateItem(
    daysOffset: 14,
    category: 'admin',
    titleKey: 'seedItemCarInsurance',
  ),
  ChecklistTemplateItem(
    daysOffset: 30,
    category: 'finance',
    titleKey: 'seedItemDepositReturn',
    descriptionKey: 'seedItemDepositReturnDesc',
  ),
  ChecklistTemplateItem(
    daysOffset: 30,
    category: 'home',
    titleKey: 'seedItemUnpackInventory',
  ),
];

/// Standardräume für Übergaben (Anhang B) als l10n-Schlüssel —
/// Vorschläge, Freitext möglich.
const List<String> standardRoomKeys = [
  'seedRoomHallway',
  'seedRoomLivingRoom',
  'seedRoomBedroom',
  'seedRoomKidsRoom',
  'seedRoomKitchen',
  'seedRoomBathroom',
  'seedRoomWc',
  'seedRoomBalcony',
  'seedRoomBasement',
  'seedRoomStorage',
  'seedRoomGarage',
];

/// Vorschläge für Schlüsseltypen (Anhang B) als l10n-Schlüssel.
const List<String> keyTypeSuggestionKeys = [
  'seedKeyTypeFlat',
  'seedKeyTypeFrontDoor',
  'seedKeyTypeMailbox',
  'seedKeyTypeBasement',
  'seedKeyTypeGarage',
  'seedKeyTypeOther',
];

/// Vorschläge für Zielräume von Kartons als l10n-Schlüssel.
const List<String> targetRoomSuggestionKeys = [
  'seedRoomLivingRoom',
  'seedRoomBedroom',
  'seedRoomKidsRoom',
  'seedRoomKitchen',
  'seedRoomBathroom',
  'seedRoomHallway',
  'seedRoomBasement',
  'seedRoomOffice',
  'seedRoomStorage',
];

/// Alter Name für [standardRoomKeys] (bis v1.9.0 Klartextliste).
const List<String> standardRooms = standardRoomKeys;

/// Alter Name für [keyTypeSuggestionKeys] (bis v1.9.0 Klartextliste).
const List<String> keyTypeSuggestions = keyTypeSuggestionKeys;

/// Alter Name für [targetRoomSuggestionKeys] (bis v1.9.0 Klartextliste).
const List<String> targetRoomSuggestions = targetRoomSuggestionKeys;
