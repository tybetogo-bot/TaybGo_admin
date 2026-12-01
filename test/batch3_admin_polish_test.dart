import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:taybgoadmin/core/config/env_config.dart';
import 'package:taybgoadmin/core/l10n/app_localizations.dart';
import 'package:taybgoadmin/core/providers/admin_provider.dart';
import 'package:taybgoadmin/core/providers/country_filter_provider.dart';
import 'package:taybgoadmin/core/providers/notification_provider.dart';
import 'package:taybgoadmin/core/services/api_service.dart';
import 'package:taybgoadmin/features/approvals/approvals_screen.dart';
import 'package:taybgoadmin/features/dashboard/dashboard_screen.dart';
import 'package:taybgoadmin/features/exports/monthly_exports_screen.dart';
import 'package:taybgoadmin/features/gift_cards/admin_gift_cards_screen.dart';
import 'package:taybgoadmin/features/orders/order_detail_screen.dart';
import 'package:taybgoadmin/features/orders/orders_screen.dart';
import 'package:taybgoadmin/features/restaurants/restaurants_screen.dart';
import 'package:taybgoadmin/features/shell/admin_shell.dart';

Widget _wrapWithApp(
  ApiService api,
  Widget child, {
  AdminProvider? adminProvider,
  void Function(AdminProvider)? onAdminCreated,
}) {
  final admin = adminProvider ?? AdminProvider(apiService: api);
  onAdminCreated?.call(admin);
  final countryFilter = CountryFilterProvider(apiService: api);
  final notifications = NotificationProvider(apiService: api);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: admin),
      ChangeNotifierProvider.value(value: countryFilter),
      ChangeNotifierProvider.value(value: notifications),
    ],
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

Widget _wrapWithRouter(
  ApiService api,
  GoRouter router, {
  required AdminProvider adminProvider,
}) {
  final countryFilter = CountryFilterProvider(apiService: api);
  final notifications = NotificationProvider(apiService: api);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: adminProvider),
      ChangeNotifierProvider.value(value: countryFilter),
      ChangeNotifierProvider.value(value: notifications),
    ],
    child: MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

void _mockUrlLauncher({
  required bool result,
  List<String>? launchedUrls,
}) {
  const codec = StandardMessageCodec();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  const channels = [
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.canLaunchUrl',
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.launchUrl',
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.openUrlInApp',
    'dev.flutter.pigeon.url_launcher_ios.UrlLauncherApi.canLaunchUrl',
    'dev.flutter.pigeon.url_launcher_ios.UrlLauncherApi.launchUrl',
  ];
  for (final channel in channels) {
    messenger.setMockMessageHandler(channel, (ByteData? message) async {
      final decoded = codec.decodeMessage(message);
      if (decoded is List && decoded.isNotEmpty && decoded.first is String) {
        if (channel.endsWith('.launchUrl') || channel.endsWith('.openUrlInApp')) {
          launchedUrls?.add(decoded.first as String);
        }
      }
      return codec.encodeMessage(<Object?>[result]);
    });
  }

  messenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/url_launcher'),
    (MethodCall call) async {
      if (call.method == 'launch' && call.arguments is Map) {
        final url = (call.arguments as Map)['url']?.toString();
        if (url != null) launchedUrls?.add(url);
      }
      return result;
    },
  );
}

void _clearUrlLauncherMock() {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  for (final channel in const [
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.canLaunchUrl',
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.launchUrl',
    'dev.flutter.pigeon.url_launcher_android.UrlLauncherApi.openUrlInApp',
    'dev.flutter.pigeon.url_launcher_ios.UrlLauncherApi.canLaunchUrl',
    'dev.flutter.pigeon.url_launcher_ios.UrlLauncherApi.launchUrl',
  ]) {
    messenger.setMockMessageHandler(channel, null);
  }
  messenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/url_launcher'),
    null,
  );
}

Map<String, dynamic> _restaurantJson({
  required int id,
  required String name,
  String status = 'ACTIVE',
  String storeType = 'RESTAURANT',
  String minOrderAmount = '0.00',
}) {
  return {
    'id': id,
    'owner_user': 100 + id,
    'name': name,
    'phone': '+4366000$id',
    'status': status,
    'is_active': status == 'ACTIVE',
    'store_type': storeType,
    'min_order_amount': minOrderAmount,
    'work_hours': const <String, dynamic>{},
    'address': {
      'id': 200 + id,
      'label': 'Store',
      'is_default': true,
      'full_address': 'Market St $id, Vienna',
      'city': 'Vienna',
    },
  };
}

Map<String, dynamic> _homeJson({
  List<Map<String, dynamic>> pendingRestaurants = const [],
}) {
  return {
    'drivers_with_locations': {'count': 0, 'results': const <dynamic>[]},
    'restaurants': {'count': 0, 'results': const <dynamic>[]},
    'pending_drivers': {'count': 0, 'results': const <dynamic>[]},
    'pending_restaurants': {
      'count': pendingRestaurants.length,
      'results': pendingRestaurants,
    },
    'orders_count_by_status': const <String, int>{'PENDING': 1},
    'drivers_count': const {'online': 1, 'offline': 0},
  };
}

void main() {
  setUp(() => EnvConfig.init(env: Environment.dev));

  group('A-M3 MonthlyExportsScreen polish', () {
    testWidgets(
      'populates store dropdowns, refreshes expired signed URL, and shows batch counts',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final launchedUrls = <String>[];
        _mockUrlLauncher(result: true, launchedUrls: launchedUrls);
        addTearDown(_clearUrlLauncherMock);

        final seenExportQueries = <Map<String, String>>[];
        Map<String, dynamic>? generatePayload;
        var refreshCount = 0;

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/restaurants/') {
              return http.Response(
                jsonEncode({
                  'count': 2,
                  'next': null,
                  'previous': null,
                  'results': [
                    _restaurantJson(
                      id: 7,
                      name: 'City Market',
                      storeType: 'GENERAL_MARKET',
                    ),
                    _restaurantJson(
                      id: 8,
                      name: 'Bistro Eight',
                      storeType: 'RESTAURANT',
                    ),
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/admin/exports/monthly/') {
              seenExportQueries.add(request.url.queryParameters);
              final isRefresh =
                  request.url.queryParameters['restaurant_id'] == '7' &&
                  request.url.queryParameters['year'] == '2026' &&
                  request.url.queryParameters['month'] == '10';
              if (isRefresh) refreshCount += 1;
              final downloadUrl = isRefresh
                  ? 'https://cdn.example.com/export-fresh.pdf'
                  : 'https://cdn.example.com/export-stale.pdf';
              final expiresAt = isRefresh
                  ? '2099-01-01T00:00:00Z'
                  : '2020-01-01T00:00:00Z';
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'next': null,
                  'previous': null,
                  'results': [
                    {
                      'id': 11,
                      'restaurant': 7,
                      'restaurant_name': 'City Market',
                      'restaurant_store_type': 'GENERAL_MARKET',
                      'year': 2026,
                      'month': 10,
                      'status': 'COMPLETED',
                      'file_format': 'PDF',
                      'row_count': 4,
                      'summary_json': {'wert_total': '180.00'},
                      'download_url': downloadUrl,
                      'download_url_expires_at': expiresAt,
                    },
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/admin/exports/monthly/generate/') {
              generatePayload = jsonDecode(request.body) as Map<String, dynamic>;
              return http.Response(
                jsonEncode({'created': 3, 'skipped': 1, 'failed': 0}),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(
          _wrapWithApp(api, const MonthlyExportsScreen()),
        );
        await tester.pumpAndSettle();

        // Filter store picker sends restaurant_id=7.
        await tester.tap(find.byKey(const Key('exports-store-picker')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('#7 · City Market').last);
        await tester.pumpAndSettle();
        expect(seenExportQueries.last['restaurant_id'], '7');

        // Expired signed URL triggers a refresh before launchUrl.
        await tester.tap(find.text('Open PDF'));
        await tester.pumpAndSettle();
        expect(refreshCount, 1);
        expect(
          launchedUrls,
          contains('https://cdn.example.com/export-fresh.pdf'),
        );

        // Generate dialog renders store picker and formats batchSummary counts.
        await tester.tap(
          find.byKey(const Key('generate-monthly-export-button')),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('generate-exports-store-picker')),
          findsOneWidget,
        );
        await tester.tap(
          find.byKey(const Key('generate-monthly-export-confirm')),
        );
        await tester.pumpAndSettle();

        expect(generatePayload?['restaurant_id'], 7);
        expect(find.text('Created 3, skipped 1, failed 0'), findsOneWidget);
      },
    );

    testWidgets('formats ApiException messages cleanly on MonthlyExportsScreen', (
      tester,
    ) async {
      final api = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/exports/monthly/') {
            return http.Response(
              jsonEncode({'detail': 'Invalid export period'}),
              400,
            );
          }
          return http.Response(jsonEncode({'count': 0, 'results': []}), 200);
        }),
      );

      await tester.pumpWidget(_wrapWithApp(api, const MonthlyExportsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Invalid export period'), findsOneWidget);
      expect(find.textContaining('ApiException'), findsNothing);
    });
  });

  group('A-M4 AdminGiftCardsScreen audit timestamps, expiry & errors', () {
    testWidgets(
      'displays audit timestamps/ledger metadata and sends expires_at when issuing',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        Map<String, dynamic>? issueBody;
        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/gift-cards/') {
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'next': null,
                  'previous': null,
                  'results': [
                    {
                      'id': 5,
                      'masked_code': 'TBG-****-5555',
                      'initial_amount': '50.00',
                      'balance': '35.00',
                      'currency': 'EUR',
                      'status': 'ACTIVE',
                      'is_claimed': true,
                    },
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/gift-cards/5/') {
              return http.Response(
                jsonEncode({
                  'id': 5,
                  'code': 'TBG-FULL-5555',
                  'masked_code': 'TBG-****-5555',
                  'initial_amount': '50.00',
                  'balance': '35.00',
                  'currency': 'EUR',
                  'status': 'ACTIVE',
                  'is_claimed': true,
                  'created_at': '2026-10-01T08:30:00Z',
                  'claimed_at': '2026-10-02T09:15:00Z',
                  'expires_at': '2027-10-01T23:59:59Z',
                  'payment_expires_at': '2026-10-01T09:00:00Z',
                  'history': [
                    {
                      'id': 91,
                      'type': 'ADJUSTMENT',
                      'label': 'Balance adjusted',
                      'amount': '-15.00',
                      'created_at': '2026-10-03T11:00:00Z',
                      'order_id': 900,
                      'performed_by': {'id': 1, 'name': 'Ops Admin'},
                      'metadata': {'reason': 'Manual bonus'},
                    },
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/admin/gift-cards/issue/') {
              issueBody = jsonDecode(request.body) as Map<String, dynamic>;
              return http.Response(
                jsonEncode({
                  'id': 6,
                  'code': 'TBG-NEW-6666',
                  'balance': '40.00',
                  'currency': 'EUR',
                  'status': 'ACTIVE',
                  'owned_by': null,
                }),
                201,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const AdminGiftCardsScreen()));
        await tester.pumpAndSettle();

        // Open card detail dialog and verify timestamps + ledger metadata.
        await tester.tap(find.text('#5 · TBG-****-5555'));
        await tester.pumpAndSettle();

        expect(find.textContaining('Created:'), findsOneWidget);
        expect(find.textContaining('Claimed:'), findsOneWidget);
        expect(find.textContaining('Expires at:'), findsOneWidget);
        expect(find.textContaining('Payment expires:'), findsOneWidget);
        expect(find.textContaining('Order #900'), findsOneWidget);
        expect(find.textContaining('Performed by: Ops Admin'), findsOneWidget);
        expect(find.textContaining('Reason: Manual bonus'), findsOneWidget);

        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Open Issue dialog, pick an expiry date, and submit.
        await tester.tap(find.byKey(const Key('issue-gift-card-button')));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('issue-gift-card-amount')),
          '40.00',
        );
        expect(find.byKey(const Key('issue-gift-card-expiry')), findsOneWidget);
        await tester.tap(find.byKey(const Key('issue-gift-card-expiry')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('issue-gift-card-expiry-clear')),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('issue-gift-card-submit')));
        await tester.pumpAndSettle();

        expect(issueBody?['amount'], '40.00');
        expect(issueBody?['expires_at'], isA<String>());
        expect((issueBody?['expires_at'] as String).isNotEmpty, isTrue);
      },
    );

    testWidgets('formats ApiException cleanly on AdminGiftCardsScreen', (
      tester,
    ) async {
      final api = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/gift-cards/') {
            return http.Response(
              jsonEncode({'detail': 'Amount exceeds limit'}),
              400,
            );
          }
          return http.Response('{}', 200);
        }),
      );

      await tester.pumpWidget(_wrapWithApp(api, const AdminGiftCardsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Amount exceeds limit'), findsOneWidget);
      expect(find.textContaining('ApiException'), findsNothing);
    });
  });

  group('A-M5 OrderDetailScreen attachments thumbnail & zoom preview', () {
    testWidgets(
      'renders image thumbnail + InteractiveViewer zoom dialog and attachment launch failure message',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        _mockUrlLauncher(result: false);
        addTearDown(_clearUrlLauncherMock);

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/orders/808/') {
              return http.Response(
                jsonEncode({
                  'id': 808,
                  'order_type': 'FOOD',
                  'fulfillment_type': 'PICKUP',
                  'payment_type': 'CASH',
                  'status': 'ACCEPTED',
                  'is_manual': false,
                  'is_paid': false,
                  'subtotal_amount': '20.00',
                  'delivery_fee': '0.00',
                  'discount_amount': '0.00',
                  'tip': '0.00',
                  'total_amount': '20.00',
                  'created_at': '2026-10-15T10:00:00Z',
                  'updated_at': '2026-10-15T10:10:00Z',
                  'customer': {
                    'id': 1,
                    'name': 'Alice',
                    'phone': '+436600001',
                  },
                  'restaurant': _restaurantJson(
                    id: 7,
                    name: 'City Market',
                    storeType: 'GENERAL_MARKET',
                  ),
                  'items': const [],
                  'attachments': const [
                    {
                      'id': 'img-1',
                      'original_filename': 'shopping_list.jpg',
                      'mime_type': 'image/jpeg',
                      'size_bytes': 2048,
                      'download_url': 'https://cdn.example.com/list.jpg',
                    },
                    {
                      'id': 'doc-2',
                      'original_filename': 'receipt.bin',
                      'mime_type': 'application/octet-stream',
                      'size_bytes': 1024,
                      'download_url': 'https://cdn.example.com/receipt.bin',
                    },
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/admin/orders/808/status-history/') {
              return http.Response(jsonEncode({'count': 0, 'results': []}), 200);
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(
          _wrapWithApp(api, const OrderDetailScreen(orderId: 808)),
        );
        await tester.pumpAndSettle();

        final thumbFinder = find.byKey(
          const Key('attachment-image-thumb-img-1'),
        );
        expect(thumbFinder, findsOneWidget);

        await tester.ensureVisible(thumbFinder);
        await tester.tap(thumbFinder);
        await tester.pumpAndSettle();

        expect(find.byType(InteractiveViewer), findsOneWidget);
        expect(find.text('shopping_list.jpg'), findsWidgets);

        await tester.tap(find.byIcon(Icons.close_rounded));
        await tester.pumpAndSettle();

        final openButtons = find.byIcon(Icons.open_in_new_rounded);
        expect(openButtons, findsNWidgets(2));
        await tester.ensureVisible(openButtons.last);
        await tester.tap(openButtons.last);
        await tester.pumpAndSettle();

        expect(find.text('Could not open attachment'), findsOneWidget);
        expect(find.text('Could not open PDF'), findsNothing);
      },
    );
  });

  group('A-M6 Approvals badges, shortcuts, Orders & Restaurants filters', () {
    testWidgets(
      'ApprovalsScreen displays General Market and min order badges on pending restaurant card',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pendingMarket = _restaurantJson(
          id: 41,
          name: 'Pending Market',
          status: 'PENDING',
          storeType: 'GENERAL_MARKET',
          minOrderAmount: '15.00',
        );

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/home/') {
              return http.Response(
                jsonEncode(_homeJson(pendingRestaurants: [pendingMarket])),
                200,
              );
            }
            if (request.url.path == '/api/admin/drivers/verification-queue/') {
              return http.Response(
                jsonEncode({'count': 0, 'results': const []}),
                200,
              );
            }
            if (request.url.path == '/api/admin/restaurants/') {
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'next': null,
                  'previous': null,
                  'results': [pendingMarket],
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const ApprovalsScreen()));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Restaurants'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('pending-restaurant-store-type-41')),
          findsOneWidget,
        );
        expect(find.text('General Market'), findsOneWidget);
        expect(find.text('Min order €15.00'), findsOneWidget);
      },
    );

    testWidgets(
      'AdminShell sidebar & DashboardScreen quick actions navigate to /exports and /gift-cards',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/home/') {
              return http.Response(jsonEncode(_homeJson()), 200);
            }
            if (request.url.path == '/api/admin/countries/') {
              return http.Response(
                jsonEncode({'count': 0, 'results': const []}),
                200,
              );
            }
            if (request.url.path == '/api/notifications') {
              return http.Response('[]', 200);
            }
            if (request.url.path == '/api/admin/exports/monthly/' ||
                request.url.path == '/api/admin/gift-cards/' ||
                request.url.path == '/api/admin/restaurants/') {
              return http.Response(
                jsonEncode({'count': 0, 'results': const []}),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        final adminProvider = AdminProvider(apiService: api);
        addTearDown(adminProvider.stopPolling);
        addTearDown(adminProvider.stopSupportPolling);

        final router = GoRouter(
          initialLocation: '/dashboard',
          routes: [
            GoRoute(
              path: '/exports',
              builder: (_, _) => const MonthlyExportsScreen(),
            ),
            GoRoute(
              path: '/gift-cards',
              builder: (_, _) => const AdminGiftCardsScreen(),
            ),
            StatefulShellRoute.indexedStack(
              builder: (_, _, navigationShell) =>
                  AdminShell(navigationShell: navigationShell),
              branches: [
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/dashboard',
                      builder: (_, _) => const DashboardScreen(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/approvals',
                      builder: (_, _) => const SizedBox(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/management',
                      builder: (_, _) => const SizedBox(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/orders',
                      builder: (_, _) => const SizedBox(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/profile',
                      builder: (_, _) => const SizedBox(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _wrapWithRouter(api, router, adminProvider: adminProvider),
        );
        await tester.pumpAndSettle();

        // Sidebar and dashboard shortcuts are both visible on desktop.
        expect(
          find.byKey(const Key('sidebar-monthly-exports')),
          findsOneWidget,
        );
        expect(find.byKey(const Key('sidebar-gift-cards')), findsOneWidget);
        expect(
          find.byKey(const Key('dashboard-monthly-exports-shortcut')),
          findsOneWidget,
        );
        expect(
          find.byKey(const Key('dashboard-gift-cards-shortcut')),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('sidebar-monthly-exports')));
        await tester.pumpAndSettle();
        expect(find.byType(MonthlyExportsScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
          '/exports',
        );

        await tester.tap(find.byIcon(Icons.arrow_back_rounded));
        await tester.pumpAndSettle();
        expect(find.byType(DashboardScreen), findsOneWidget);

        await tester.tap(find.byKey(const Key('dashboard-gift-cards-shortcut')));
        await tester.pumpAndSettle();
        expect(find.byType(AdminGiftCardsScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
          '/gift-cards',
        );

        adminProvider.stopPolling();
        adminProvider.stopSupportPolling();
      },
    );

    testWidgets(
      'OrdersScreen sends fulfillment_type and store_type query params',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final seenQueries = <Map<String, String>>[];
        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/orders/') {
              seenQueries.add(request.url.queryParameters);
              return http.Response(
                jsonEncode({'count': 0, 'results': const []}),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const OrdersScreen()));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('orders-fulfillment-filter')),
          findsOneWidget,
        );
        expect(
          find.byKey(const Key('orders-store-type-filter')),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('orders-fulfillment-filter')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Pickup').last);
        await tester.pumpAndSettle();
        expect(seenQueries.last['fulfillment_type'], 'PICKUP');

        await tester.tap(find.byKey(const Key('orders-store-type-filter')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('General Market').last);
        await tester.pumpAndSettle();
        expect(seenQueries.last['fulfillment_type'], 'PICKUP');
        expect(seenQueries.last['store_type'], 'GENERAL_MARKET');
      },
    );

    testWidgets(
      'RestaurantsScreen sends store_type param and AdminProvider preserves unfiltered summaries',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final seenQueries = <Map<String, String>>[];
        final market = _restaurantJson(
          id: 7,
          name: 'City Market',
          storeType: 'GENERAL_MARKET',
        );
        final bistro = _restaurantJson(
          id: 8,
          name: 'Bistro Eight',
          storeType: 'RESTAURANT',
        );

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/restaurants/') {
              seenQueries.add(request.url.queryParameters);
              final storeType = request.url.queryParameters['store_type'];
              final results = storeType == 'GENERAL_MARKET'
                  ? [market]
                  : [market, bistro];
              return http.Response(
                jsonEncode({
                  'count': results.length,
                  'next': null,
                  'previous': null,
                  'results': results,
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        final adminProvider = AdminProvider(apiService: api);
        await tester.pumpWidget(
          _wrapWithApp(
            api,
            const RestaurantsScreen(),
            adminProvider: adminProvider,
          ),
        );
        await tester.pumpAndSettle();

        expect(adminProvider.managementRestaurantsSummaryTotal, 2);

        await tester.tap(find.text('All store types'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('General Market').last);
        await tester.pumpAndSettle();

        expect(seenQueries.last['store_type'], 'GENERAL_MARKET');
        expect(adminProvider.managementRestaurants, hasLength(1));
        expect(adminProvider.managementRestaurantsSummaryTotal, 2);
      },
    );

    testWidgets(
      'OrderDetailScreen renders Change Request History with Seller Override badge, customer note, and item diffs',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/orders/412/') {
              return http.Response(
                jsonEncode({
                  'id': 412,
                  'order_type': 'FOOD',
                  'fulfillment_type': 'DELIVERY',
                  'payment_type': 'CASH',
                  'status': 'ACCEPTED',
                  'is_manual': false,
                  'is_paid': false,
                  'total_amount': '19.00',
                  'cash_amount_due': '19.00',
                  'items': const [],
                  'latest_change_request': {
                    'id': 'cr-ov-1',
                    'status': 'APPLIED',
                    'previous_total': '20.00',
                    'proposed_total': '19.00',
                    'delta_amount': '-1.00',
                    'reason': 'Confirmed by phone',
                    'customer_note': 'Leave at door please',
                    'applied_by_seller_override': true,
                    'requested_by_name': 'Market Owner',
                    'decided_by_name': 'Market Owner',
                    'original_items': [
                      {'item_id': 1, 'name': 'Olive Oil 1L', 'quantity': 1},
                    ],
                    'proposed_items': [
                      {'item_id': 2, 'name': 'Olive Oil 750ml', 'quantity': 1},
                    ],
                    'applied_at': '2026-12-01T14:30:00Z',
                  },
                  'change_request_history': [
                    {
                      'id': 'cr-ov-1',
                      'status': 'APPLIED',
                      'previous_total': '20.00',
                      'proposed_total': '19.00',
                      'delta_amount': '-1.00',
                      'reason': 'Confirmed by phone',
                      'customer_note': 'Leave at door please',
                      'applied_by_seller_override': true,
                      'requested_by_name': 'Market Owner',
                      'decided_by_name': 'Market Owner',
                      'original_items': [
                        {'item_id': 1, 'name': 'Olive Oil 1L', 'quantity': 1},
                      ],
                      'proposed_items': [
                        {'item_id': 2, 'name': 'Olive Oil 750ml', 'quantity': 1},
                      ],
                      'applied_at': '2026-12-01T14:30:00Z',
                    },
                  ],
                }),
                200,
              );
            }
            if (request.url.path == '/api/admin/orders/412/history/') {
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'next': null,
                  'previous': null,
                  'results': [
                    {
                      'status': 'ACCEPTED',
                      'timestamp': '2026-12-01T14:00:00Z',
                    },
                  ],
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(
          _wrapWithApp(api, const OrderDetailScreen(orderId: 412)),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('admin-change-request-history-panel')),
          findsOneWidget,
        );
        expect(find.text('Applied (Seller Override)'), findsOneWidget);
        expect(find.text('Leave at door please'), findsOneWidget);
        expect(find.textContaining('Olive Oil 1L'), findsOneWidget);
        expect(find.textContaining('Olive Oil 750ml'), findsOneWidget);
        expect(find.textContaining('€20.00 -> €19.00'), findsOneWidget);
      },
    );
  });
}
