/// Aufloesung der Seed-Schluessel (Checkliste, Standardraeume,
/// Schluesseltypen, Zielraeume) in die aktuell gewaehlte Sprache.
///
/// Die Seed-Tabellen in seed.dart fuehren nur noch Schluessel; eingefuegt
/// wird der Text in der Sprache, die beim Erstellen des Umzugs/der
/// Uebergabe aktiv ist (Spezifikation §6.5, §10.20). Danach gehoeren die
/// Eintraege dem Nutzer und werden nicht erneut uebersetzt.
library;

import '../../l10n/generated/app_localizations.dart';

/// Liefert den lokalisierten Text zu einem Seed-Schluessel.
/// Unbekannte Schluessel fallen auf den Schluessel selbst zurueck
/// (defensiv; alle Seed-Schluessel sind unten abgedeckt).
String seedText(AppLocalizations l10n, String key) {
  switch (key) {
    case 'seedItemBroadcastFee':
      return l10n.seedItemBroadcastFee;
    case 'seedItemCarInsurance':
      return l10n.seedItemCarInsurance;
    case 'seedItemDefrostFridge':
      return l10n.seedItemDefrostFridge;
    case 'seedItemDepositReturn':
      return l10n.seedItemDepositReturn;
    case 'seedItemDepositReturnDesc':
      return l10n.seedItemDepositReturnDesc;
    case 'seedItemHandoverProtocol':
      return l10n.seedItemHandoverProtocol;
    case 'seedItemInternet':
      return l10n.seedItemInternet;
    case 'seedItemKeyHandoverDates':
      return l10n.seedItemKeyHandoverDates;
    case 'seedItemLeaseSigned':
      return l10n.seedItemLeaseSigned;
    case 'seedItemMailForwarding':
      return l10n.seedItemMailForwarding;
    case 'seedItemMeterPhotos':
      return l10n.seedItemMeterPhotos;
    case 'seedItemMeterPhotosDesc':
      return l10n.seedItemMeterPhotosDesc;
    case 'seedItemMovers':
      return l10n.seedItemMovers;
    case 'seedItemMovingDay':
      return l10n.seedItemMovingDay;
    case 'seedItemNamePlates':
      return l10n.seedItemNamePlates;
    case 'seedItemNotifyAddress':
      return l10n.seedItemNotifyAddress;
    case 'seedItemPackingSupplies':
      return l10n.seedItemPackingSupplies;
    case 'seedItemRegistration':
      return l10n.seedItemRegistration;
    case 'seedItemRegistrationDesc':
      return l10n.seedItemRegistrationDesc;
    case 'seedItemStandingOrders':
      return l10n.seedItemStandingOrders;
    case 'seedItemTerminateOld':
      return l10n.seedItemTerminateOld;
    case 'seedItemTerminateOldDesc':
      return l10n.seedItemTerminateOldDesc;
    case 'seedItemUnpackInventory':
      return l10n.seedItemUnpackInventory;
    case 'seedItemUtilities':
      return l10n.seedItemUtilities;
    case 'seedItemUtilitiesDesc':
      return l10n.seedItemUtilitiesDesc;
    case 'seedKeyTypeBasement':
      return l10n.seedKeyTypeBasement;
    case 'seedKeyTypeFlat':
      return l10n.seedKeyTypeFlat;
    case 'seedKeyTypeFrontDoor':
      return l10n.seedKeyTypeFrontDoor;
    case 'seedKeyTypeGarage':
      return l10n.seedKeyTypeGarage;
    case 'seedKeyTypeMailbox':
      return l10n.seedKeyTypeMailbox;
    case 'seedKeyTypeOther':
      return l10n.seedKeyTypeOther;
    case 'seedRoomBalcony':
      return l10n.seedRoomBalcony;
    case 'seedRoomBasement':
      return l10n.seedRoomBasement;
    case 'seedRoomBathroom':
      return l10n.seedRoomBathroom;
    case 'seedRoomBedroom':
      return l10n.seedRoomBedroom;
    case 'seedRoomGarage':
      return l10n.seedRoomGarage;
    case 'seedRoomHallway':
      return l10n.seedRoomHallway;
    case 'seedRoomKidsRoom':
      return l10n.seedRoomKidsRoom;
    case 'seedRoomKitchen':
      return l10n.seedRoomKitchen;
    case 'seedRoomLivingRoom':
      return l10n.seedRoomLivingRoom;
    case 'seedRoomOffice':
      return l10n.seedRoomOffice;
    case 'seedRoomStorage':
      return l10n.seedRoomStorage;
    case 'seedRoomWc':
      return l10n.seedRoomWc;
    default:
      return key;
  }
}
