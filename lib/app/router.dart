/// Deklarative Routen (go_router, Spezifikation §11.2) mit Shell und
/// Bottom-Navigation: Start · Übergabe · Umzug · Tresor · Mehr.
/// QR-Scans mit UT1-Payload navigieren direkt zum Karton.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'l10n_ext.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/handover/presentation/defect_timeline_screen.dart';
import '../features/handover/presentation/deposit_screen.dart';
import '../features/handover/presentation/handover_compare_screen.dart';
import '../features/handover/presentation/handover_detail_screen.dart';
import '../features/handover/presentation/handover_form_screen.dart';
import '../features/handover/presentation/handover_ledger_screen.dart';
import '../features/handover/presentation/handover_list_screen.dart';
import '../features/handover/presentation/handover_pdf_screen.dart';
import '../features/handover/presentation/keys_screen.dart';
import '../features/handover/presentation/handover_presets_screen.dart';
import '../features/handover/presentation/landlord_confirmation_screen.dart';
import '../features/handover/presentation/meter_course_screen.dart';
import '../features/handover/presentation/meters_screen.dart';
import '../features/handover/presentation/room_detail_screen.dart';
import '../features/handover/presentation/rooms_screen.dart';
import '../features/handover/presentation/sign_screen.dart';
import '../features/move/presentation/box_detail_screen.dart';
import '../features/move/presentation/boxes_screen.dart';
import '../features/move/presentation/checklist_screen.dart';
import '../features/move/presentation/costs_screen.dart';
import '../features/move/presentation/inventory_screen.dart';
import '../features/move/presentation/labels_screen.dart';
import '../features/move/presentation/move_case_detail_screen.dart';
import '../features/move/presentation/move_cases_screen.dart';
import '../features/move/presentation/move_detail_screen.dart';
import '../features/move/presentation/move_find_screen.dart';
import '../features/move/presentation/move_form_screen.dart';
import '../features/move/presentation/move_list_screen.dart';
import '../features/move/presentation/scan_screen.dart';
import '../features/search/presentation/search_screen.dart';
import '../features/settings/presentation/backup_screen.dart';
import '../features/settings/presentation/legal_screen.dart';
import '../features/settings/presentation/term_aid_screen.dart';
import '../features/settings/presentation/more_screen.dart';
import '../features/settings/presentation/onboarding_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/storage_screen.dart';
import '../features/vault/presentation/cancellation_package_screen.dart';
import '../features/vault/presentation/document_form_screen.dart';
import '../features/vault/presentation/document_links_screen.dart';
import '../features/vault/presentation/document_viewer_screen.dart';
import '../features/vault/presentation/docx_edit_screen.dart';
import '../features/vault/presentation/image_editor_screen.dart';
import '../features/vault/presentation/rich_editor_screen.dart';
import '../features/vault/presentation/text_editor_screen.dart';
import '../features/vault/presentation/emergency_card_screen.dart';
import '../features/vault/presentation/pdf_pro_screen.dart';
import '../features/vault/presentation/pdf_tools_screen.dart';
import '../features/vault/presentation/saved_signatures_screen.dart';
import '../features/vault/presentation/redact_screen.dart';
import '../features/vault/presentation/subscription_form_screen.dart';
import '../features/vault/presentation/subscriptions_screen.dart';
import '../features/vault/presentation/vault_home_screen.dart';
import '../features/documents/presentation/csv_grid_screen.dart';
import '../features/documents/presentation/docx_structure_screen.dart';
import '../features/documents/presentation/external_intent_gate.dart';
import '../features/documents/presentation/external_text_editor_screen.dart';
import '../features/html_templates/presentation/html_template_editor_screen.dart';
import '../features/templates/presentation/template_flow_screen.dart';
import '../features/templates/presentation/templates_home_screen.dart';

/// Ob das Onboarding gesehen wurde (in main() aus den Einstellungen gesetzt).
final onboardingSeenProvider = StateProvider<bool>((ref) => true);

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    redirect: (context, state) {
      final seen = ref.read(onboardingSeenProvider);
      final onOnboarding = state.matchedLocation == '/onboarding';
      if (!seen && !onOnboarding) return '/onboarding';
      if (seen && onOnboarding) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(child: ExternalIntentGate(child: child)),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const DashboardScreen(),
          ),
          // ---------------------------------------------------------- Übergabe
          GoRoute(
            path: '/handover',
            builder: (context, state) => const HandoverListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const HandoverFormScreen(),
              ),
              GoRoute(
                // Muss vor ':id' stehen, sonst schluckt der Parameter
                // das Segment „presets" (Paket 3).
                path: 'presets',
                builder: (context, state) => const HandoverPresetsScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    HandoverDetailScreen(id: state.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => HandoverFormScreen(
                        id: state.pathParameters['id']),
                  ),
                  GoRoute(
                    path: 'rooms',
                    builder: (context, state) =>
                        RoomsScreen(handoverId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: ':roomId',
                        builder: (context, state) => RoomDetailScreen(
                          handoverId: state.pathParameters['id']!,
                          roomId: state.pathParameters['roomId']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'meters',
                    builder: (context, state) =>
                        MetersScreen(handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'keys',
                    builder: (context, state) =>
                        KeysScreen(handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'ledger',
                    builder: (context, state) => HandoverLedgerScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'sign',
                    builder: (context, state) =>
                        SignScreen(handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'pdf',
                    builder: (context, state) => HandoverPdfScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'compare',
                    builder: (context, state) => HandoverCompareScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'landlord-confirmation',
                    builder: (context, state) =>
                        LandlordConfirmationScreen(
                            handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'deposit',
                    builder: (context, state) => DepositScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'defects-timeline',
                    builder: (context, state) => DefectTimelineScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'meter-course',
                    builder: (context, state) => MeterCourseScreen(
                        handoverId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------- Umzug
          GoRoute(
            path: '/move',
            builder: (context, state) => const MoveListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const MoveFormScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    MoveDetailScreen(id: state.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) =>
                        MoveFormScreen(id: state.pathParameters['id']),
                  ),
                  GoRoute(
                    path: 'boxes',
                    builder: (context, state) =>
                        BoxesScreen(moveId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: ':boxId',
                        builder: (context, state) => BoxDetailScreen(
                          moveId: state.pathParameters['id']!,
                          boxId: state.pathParameters['boxId']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'scan',
                    builder: (context, state) =>
                        ScanScreen(moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'checklist',
                    builder: (context, state) => ChecklistScreen(
                        moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'costs',
                    builder: (context, state) =>
                        CostsScreen(moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'labels',
                    builder: (context, state) =>
                        LabelsScreen(moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'inventory',
                    builder: (context, state) => InventoryScreen(
                        moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'find',
                    builder: (context, state) =>
                        MoveFindScreen(moveId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'cases',
                    builder: (context, state) =>
                        MoveCasesScreen(moveId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: ':caseId',
                        builder: (context, state) => MoveCaseDetailScreen(
                          moveId: state.pathParameters['id']!,
                          caseId: state.pathParameters['caseId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------ Tresor
          GoRoute(
            path: '/vault',
            builder: (context, state) => const VaultHomeScreen(),
            routes: [
              GoRoute(
                path: 'doc/new',
                builder: (context, state) => const DocumentFormScreen(),
              ),
              GoRoute(
                path: 'doc/rich/new',
                builder: (context, state) => const RichEditorScreen(),
              ),
              GoRoute(
                path: 'doc/:id',
                builder: (context, state) => DocumentFormScreen(
                    id: state.pathParameters['id']),
                routes: [
                  GoRoute(
                    path: 'view',
                    builder: (context, state) => DocumentViewerScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => TextEditorScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'docx-edit',
                    builder: (context, state) => DocxEditScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'text-edit',
                    builder: (context, state) => ExternalTextEditorScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'csv-edit',
                    builder: (context, state) => CsvGridScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'struct-edit',
                    builder: (context, state) => DocxStructureScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'rich-edit',
                    builder: (context, state) => RichEditorScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'rich-convert',
                    builder: (context, state) => RichEditorScreen(
                        convertFromId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'image-edit',
                    builder: (context, state) => ImageEditorScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'links',
                    builder: (context, state) => DocumentLinksScreen(
                        id: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: 'cancel-package',
                    builder: (context, state) => CancellationPackageScreen(
                        id: state.pathParameters['id']!),
                  ),
                ],
              ),
              GoRoute(
                path: 'subs',
                builder: (context, state) => const SubscriptionsScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) =>
                        const SubscriptionFormScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => SubscriptionFormScreen(
                        id: state.pathParameters['id']),
                  ),
                ],
              ),
              GoRoute(
                path: 'emergency',
                builder: (context, state) => const EmergencyCardScreen(),
              ),
              GoRoute(
                path: 'signatures',
                builder: (context, state) => const SavedSignaturesScreen(),
              ),
              GoRoute(
                path: 'tools',
                builder: (context, state) => const PdfToolsScreen(),
                routes: [
                  GoRoute(
                    path: 'redact',
                    builder: (context, state) => const RedactScreen(),
                  ),
                  GoRoute(
                    path: 'pro',
                    builder: (context, state) => const PdfProScreen(),
                  ),
                ],
              ),
            ],
          ),
          // --------------------------------------------------------- Vorlagen
          GoRoute(
            path: '/templates',
            builder: (context, state) => const TemplatesHomeScreen(),
            routes: [
              GoRoute(
                path: 'doc/:id',
                builder: (context, state) =>
                    TemplateDocScreen(id: state.pathParameters['id']!),
              ),
              // HTML-Vorlagen-Engine (§10.12): neuer Entwurf zu einem
              // Paket (Prefill per extra aus Übergabe/Umzug möglich)
              // bzw. gespeicherter Entwurf weiterbearbeiten.
              GoRoute(
                path: 'html/:packageId',
                builder: (context, state) => HtmlTemplateEditorScreen(
                  packageId: state.pathParameters['packageId']!,
                  prefill: state.extra as HtmlTemplatePrefill?,
                ),
              ),
              GoRoute(
                path: 'html-draft/:docId',
                builder: (context, state) => HtmlTemplateEditorScreen(
                  draftId: state.pathParameters['docId']!,
                ),
              ),
              GoRoute(
                path: ':type',
                builder: (context, state) => TemplateFlowScreen(
                    typeId: state.pathParameters['type']!),
              ),
            ],
          ),
          // ------------------------------------------------------------- Suche
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          // -------------------------------------------------------------- Mehr
          GoRoute(
            path: '/more',
            builder: (context, state) => const MoreScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
            routes: [
              GoRoute(
                path: 'backup',
                builder: (context, state) => const BackupScreen(),
              ),
              GoRoute(
                path: 'storage',
                builder: (context, state) => const StorageScreen(),
              ),
              GoRoute(
                path: 'legal',
                builder: (context, state) => const LegalScreen(),
              ),
              GoRoute(
                path: 'term-aid',
                builder: (context, state) => const TermAidScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Shell mit Bottom-Navigation; der aktive Tab folgt der aktuellen Route.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  int _indexForLocation(String location) {
    if (location.startsWith('/handover')) return 1;
    if (location.startsWith('/move')) return 2;
    if (location.startsWith('/vault')) return 3;
    if (location.startsWith('/more') || location.startsWith('/settings')) {
      return 4;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final index = _indexForLocation(location);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          switch (i) {
            case 0:
              context.go('/');
            case 1:
              context.go('/handover');
            case 2:
              context.go('/move');
            case 3:
              context.go('/vault');
            case 4:
              context.go('/more');
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: context.l10n.navStart,
          ),
          NavigationDestination(
            icon: const Icon(Icons.key_outlined),
            selectedIcon: const Icon(Icons.key),
            label: context.l10n.navHandover,
          ),
          NavigationDestination(
            icon: const Icon(Icons.inventory_2_outlined),
            selectedIcon: const Icon(Icons.inventory_2),
            label: context.l10n.navMove,
          ),
          NavigationDestination(
            icon: const Icon(Icons.lock_outlined),
            selectedIcon: const Icon(Icons.lock),
            label: context.l10n.navVault,
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz),
            selectedIcon: const Icon(Icons.more_horiz),
            label: context.l10n.navMore,
          ),
        ],
      ),
    );
  }
}
