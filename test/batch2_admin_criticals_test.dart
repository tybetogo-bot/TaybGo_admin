import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:taybgoadmin/core/config/env_config.dart';
import 'package:taybgoadmin/core/l10n/app_localizations.dart';
import 'package:taybgoadmin/core/models/admin_order.dart';
import 'package:taybgoadmin/core/providers/admin_provider.dart';
import 'package:taybgoadmin/core/providers/country_filter_provider.dart';
import 'package:taybgoadmin/core/services/api_service.dart';
import 'package:taybgoadmin/features/exports/monthly_exports_screen.dart';
import 'package:taybgoadmin/features/gift_cards/admin_gift_cards_screen.dart';
import 'package:taybgoadmin/features/management/add_user_screen.dart';
import 'package:taybgoadmin/features/orders/order_detail_screen.dart';
import 'package:taybgoadmin/features/orders/orders_screen.dart';
import 'package:taybgoadmin/features/restaurants/restaurant_detail_screen.dart';

Widget _wrapWithApp(ApiService api, Widget child) {
  final adminProvider = AdminProvider(apiService: api);
  final countryFilter = CountryFilterProvider(apiService: api);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: adminProvider),
      ChangeNotifierProvider.value(value: countryFilter),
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

Map<String, dynamic> _exportJson(int id, {String? name}) => {
  'id': id,
  'restaurant': 10 + id,
  'restaurant_name': name ?? 'Store $id',
  'restaurant_store_type': 'GENERAL_MARKET',
  'year': 2026,
  'month': 10,
  'status': 'COMPLETED',
  'file_format': 'PDF',
  'row_count': id * 2,
  'summary_json': {'wert_total': '120.00'},
  'download_url': 'https://cdn.example.com/export-$id.pdf',
};

Map<String, dynamic> _giftCardJson(int id) => {
  'id': id,
  'masked_code': 'TBG-****-${id.toString().padLeft(4, '0')}',
  'initial_amount': '50.00',
  'balance': '25.00',
  'currency': 'EUR',
  'status': 'ACTIVE',
  'is_claimed': false,
};

Map<String, dynamic> _baseOrderJson({
  required int id,
  String fulfillmentType = 'DELIVERY',
  String status = 'PENDING',
  String storeType = 'RESTAURANT',
  String totalAmount = '24.00',
  String subtotalAmount = '20.00',
  String deliveryFee = '4.00',
  String tip = '0.00',
  String? giftCardApplied,
  String? cardDue,
  String? cashDue,
  String? deliveryInstructions,
  Map<String, dynamic>? driver,
  DateTime? dispatchStartedAt,
  bool hasPendingChangeRequest = false,
  Map<String, dynamic>? pendingChangeRequest,
  List<Map<String, dynamic>> attachments = const [],
}) {
  return {
    'id': id,
    'order_type': 'FOOD',
    'fulfillment_type': fulfillmentType,
    'payment_type': 'CASH',
    'status': status,
    'is_manual': false,
    'is_paid': giftCardApplied != null && cardDue == null && cashDue == null,
    'subtotal_amount': subtotalAmount,
    'delivery_fee': deliveryFee,
    'discount_amount': '0.00',
    'tip': tip,
    'total_amount': totalAmount,
    'gift_card_amount_applied': ?giftCardApplied,
    'card_amount_due': ?cardDue,
    'cash_amount_due': ?cashDue,
    'delivery_instructions': ?deliveryInstructions,
    'driver': ?driver,
    if (dispatchStartedAt != null)
      'dispatch_started_at': dispatchStartedAt.toIso8601String(),
    'created_at': '2026-10-15T10:00:00Z',
    'updated_at': '2026-10-15T10:15:00Z',
    'customer': {'id': 1, 'name': 'Alice Customer', 'phone': '+436600001'},
    'restaurant': {
      'id': 7,
      'name': storeType == 'GENERAL_MARKET' ? 'City Market' : 'Test Bistro',
      'phone': '+436600002',
      'status': 'ACTIVE',
      'store_type': storeType,
      'address': {
        'id': 11,
        'label': 'Store',
        'is_default': true,
        'full_address': 'Market St 1, Vienna',
        'city': 'Vienna',
      },
    },
    'pickup_address': {
      'id': 11,
      'label': 'Store',
      'is_default': true,
      'full_address': 'Market St 1, Vienna',
      'city': 'Vienna',
    },
    if (fulfillmentType != 'PICKUP')
      'dropoff_address': {
        'id': 12,
        'label': 'Home',
        'is_default': false,
        'full_address': 'Ringstrasse 5, Vienna',
        'city': 'Vienna',
      },
    'items': [
      {
        'id': 1,
        'item': 10,
        'item_name': 'Olive Oil',
        'item_price': subtotalAmount,
        'quantity': 1,
        'line_total': subtotalAmount,
      },
    ],
    'attachments': attachments,
    'has_pending_change_request': hasPendingChangeRequest,
    'pending_change_request': ?pendingChangeRequest,
  };
}

void main() {
  setUp(() => EnvConfig.init(env: Environment.dev));

  group('A-C1 Pagination for Monthly Exports and Gift Cards', () {
    test('ApiService collects all pages for exports and gift cards', () async {
      final exportPagesRequested = <String?>[];
      final cardPagesRequested = <String?>[];
      final api = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/exports/monthly/') {
            final page = request.url.queryParameters['page'];
            exportPagesRequested.add(page);
            if (page == '2') {
              return http.Response(
                jsonEncode({
                  'count': 25,
                  'next': null,
                  'previous': 'https://api.example/exports/?page=1',
                  'results': [
                    for (var i = 21; i <= 25; i++) _exportJson(i),
                  ],
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'count': 25,
                'next': 'https://api.example/exports/?page=2',
                'previous': null,
                'results': [
                  for (var i = 1; i <= 20; i++) _exportJson(i),
                ],
              }),
              200,
            );
          }

          if (request.url.path == '/api/admin/gift-cards/') {
            final page = request.url.queryParameters['page'];
            cardPagesRequested.add(page);
            if (page == '2') {
              return http.Response(
                jsonEncode({
                  'count': 25,
                  'next': null,
                  'previous': 'https://api.example/cards/?page=1',
                  'results': [
                    for (var i = 21; i <= 25; i++) _giftCardJson(i),
                  ],
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'count': 25,
                'next': 'https://api.example/cards/?page=2',
                'previous': null,
                'results': [
                  for (var i = 1; i <= 20; i++) _giftCardJson(i),
                ],
              }),
              200,
            );
          }
          return http.Response('{}', 404);
        }),
      );

      final allExports = await api.getMonthlyStoreExports();
      expect(allExports, hasLength(25));
      expect(allExports.last.id, 25);
      expect(exportPagesRequested, [null, '2']);

      final page1Cards = await api.getAdminGiftCardsPage(page: 1);
      expect(page1Cards.count, 25);
      expect(page1Cards.hasNext, isTrue);
      expect(page1Cards.results, hasLength(20));

      cardPagesRequested.clear();
      final allCards = await api.getAdminGiftCards();
      expect(allCards, hasLength(25));
      expect(allCards.last.id, 25);
      expect(cardPagesRequested, [null, '2']);
    });

    testWidgets(
      'MonthlyExportsScreen paginates and resets to page 1 on filter change',
      (tester) async {
        final seenQueries = <Map<String, String>>[];
        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/exports/monthly/') {
              seenQueries.add(request.url.queryParameters);
              final page = request.url.queryParameters['page'];
              if (page == '2') {
                return http.Response(
                  jsonEncode({
                    'count': 25,
                    'next': null,
                    'previous': 'https://api.example/exports/?page=1',
                    'results': [_exportJson(21, name: 'Page 2 Export')],
                  }),
                  200,
                );
              }
              return http.Response(
                jsonEncode({
                  'count': 25,
                  'next': 'https://api.example/exports/?page=2',
                  'previous': null,
                  'results': [_exportJson(1, name: 'Page 1 Export')],
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const MonthlyExportsScreen()));
        await tester.pumpAndSettle();

        expect(find.text('Page 1 Export (#11)'), findsOneWidget);
        expect(find.text('Page 1 · 25 total'), findsOneWidget);

        await tester.tap(find.byKey(const Key('exports-next-page')));
        await tester.pumpAndSettle();

        expect(find.text('Page 2 Export (#31)'), findsOneWidget);
        expect(find.text('Page 2 · 25 total'), findsOneWidget);
        expect(seenQueries.last['page'], '2');

        // Changing store type filter should reset back to page 1.
        await tester.tap(find.text('All store types'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Restaurant').last);
        await tester.pumpAndSettle();

        expect(find.text('Page 1 Export (#11)'), findsOneWidget);
        expect(seenQueries.last.containsKey('page'), isFalse);
        expect(seenQueries.last['store_type'], 'RESTAURANT');
      },
    );

    testWidgets('AdminGiftCardsScreen navigates across pages', (tester) async {
      final api = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/gift-cards/') {
            final page = request.url.queryParameters['page'];
            if (page == '2') {
              return http.Response(
                jsonEncode({
                  'count': 25,
                  'next': null,
                  'previous': 'https://api.example/cards/?page=1',
                  'results': [_giftCardJson(21)],
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'count': 25,
                'next': 'https://api.example/cards/?page=2',
                'previous': null,
                'results': [_giftCardJson(1)],
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
      );

      await tester.pumpWidget(_wrapWithApp(api, const AdminGiftCardsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('#1 · TBG-****-0001'), findsOneWidget);
      expect(find.text('Page 1 · 25 total'), findsOneWidget);

      await tester.tap(find.byKey(const Key('gift-cards-next-page')));
      await tester.pumpAndSettle();

      expect(find.text('#21 · TBG-****-0021'), findsOneWidget);
      expect(find.text('Page 2 · 25 total'), findsOneWidget);
    });
  });

  group('A-C2 & A-C3 Status labels and localization cleanup', () {
    test(
      'AppLocalizations uses General Market terminology with zero mojibake',
      () {
        const forbidden = [
          'supermarket',
          'supermarkt',
          'سوبرماركت',
          'بقالة',
          'épicerie',
        ];
        for (final code in const ['en', 'ar', 'nl', 'fr', 'de']) {
          final l = AppLocalizations(Locale(code));
          final market = l.storeTypeGeneralMarket.toLowerCase();
          for (final word in forbidden) {
            expect(market, isNot(contains(word)), reason: 'locale=$code');
          }
          for (final text in [
            l.restaurantActivated('Shop'),
            l.failed('err'),
            l.driverSuspended('Driver'),
            l.driverActivated('Driver'),
            l.readyForPickup,
            l.paidInFullWithGiftCard,
            l.pendingChangeRequest,
            l.missingOwnerEmailWarning,
          ]) {
            expect(text, isNot(contains('Ã')), reason: 'locale=$code');
            expect(text, isNot(contains('Ø')), reason: 'locale=$code');
            expect(text, isNot(contains('Ù')), reason: 'locale=$code');
          }
        }
        expect(AppLocalizations(const Locale('ar')).storeTypeGeneralMarket, 'متجر عام');
        expect(
          AppLocalizations(const Locale('en')).orderStatusLabel(
            'RESTAURANT_DELIVERED',
            isPickup: true,
          ),
          'Ready for pickup',
        );
      },
    );

    testWidgets(
      'OrdersScreen supports RESTAURANT_DELIVERED for pickup and delivery',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/orders/') {
              return http.Response(
                jsonEncode({
                  'count': 2,
                  'next': null,
                  'previous': null,
                  'results': [
                    _baseOrderJson(
                      id: 501,
                      fulfillmentType: 'PICKUP',
                      status: 'RESTAURANT_DELIVERED',
                      storeType: 'GENERAL_MARKET',
                      totalAmount: '18.50',
                      giftCardApplied: '5.00',
                      cashDue: '13.50',
                      hasPendingChangeRequest: true,
                      attachments: const [
                        {
                          'id': 'att-1',
                          'original_filename': 'list.pdf',
                          'mime_type': 'application/pdf',
                          'size_bytes': 123,
                        },
                      ],
                    ),
                    _baseOrderJson(
                      id: 502,
                      fulfillmentType: 'DELIVERY',
                      status: 'RESTAURANT_DELIVERED',
                      totalAmount: '24.00',
                    ),
                  ],
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const OrdersScreen()));
        await tester.pumpAndSettle();

        expect(find.text('Ready for pickup'), findsOneWidget);
        expect(find.text('Restaurant delivered'), findsOneWidget);
        expect(find.text('General Market'), findsOneWidget);
        expect(find.text('Partial gift card'), findsOneWidget);
        expect(find.text('Pending change request'), findsOneWidget);
        // Active count tile should count both RESTAURANT_DELIVERED orders (= 2).
        expect(find.text('2'), findsWidgets);
        expect(find.text('€18.50'), findsOneWidget);
        expect(find.text('€24.00'), findsOneWidget);

        // Status filter dropdown should include RESTAURANT_DELIVERED.
        await tester.tap(find.text('All statuses'));
        await tester.pumpAndSettle();
        expect(find.text('Restaurant delivered'), findsWidgets);
      },
    );
  });

  group('A-C4 & A-M1 Order Detail parity, change request, pickup, gift card', () {
    test('AdminOrder parses pending_change_request and store_type', () {
      final order = AdminOrder.fromJson(
        _baseOrderJson(
          id: 900,
          storeType: 'GENERAL_MARKET',
          giftCardApplied: '10.00',
          cashDue: '14.00',
          hasPendingChangeRequest: true,
          pendingChangeRequest: {
            'id': 17,
            'status': 'PAYMENT_REQUIRED',
            'original_total_amount': '20.00',
            'proposed_total_amount': '24.50',
            'price_difference': '4.50',
            'reason': 'Weight adjustment',
            'expires_at': '2026-10-15T12:00:00Z',
          },
        ),
      );

      expect(order.isGeneralMarket, isTrue);
      expect(order.isPartialGiftCard, isTrue);
      expect(order.isFullGiftCard, isFalse);
      expect(order.hasActiveChangeRequest, isTrue);
      expect(order.pendingChangeRequest?.isPaymentRequired, isTrue);
      expect(order.pendingChangeRequest?.previousTotal, '20.00');
      expect(order.pendingChangeRequest?.proposedTotal, '24.50');
      expect(order.pendingChangeRequest?.deltaAmount, '4.50');
      expect(order.pendingChangeRequest?.reason, 'Weight adjustment');
    });

    testWidgets(
      'OrderDetailScreen renders pickup General Market + pending change request',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/orders/701/') {
              return http.Response(
                jsonEncode(
                  _baseOrderJson(
                    id: 701,
                    fulfillmentType: 'PICKUP',
                    status: 'RESTAURANT_DELIVERED',
                    storeType: 'GENERAL_MARKET',
                    subtotalAmount: '28.00',
                    deliveryFee: '0.00',
                    tip: '0.00',
                    totalAmount: '28.00',
                    giftCardApplied: '28.00',
                    driver: null,
                    dispatchStartedAt: null,
                    deliveryInstructions: '',
                    hasPendingChangeRequest: true,
                    pendingChangeRequest: {
                      'id': 22,
                      'status': 'PAYMENT_REQUIRED',
                      'previous_total': '20.00',
                      'proposed_total': '24.50',
                      'delta_amount': '4.50',
                      'reason': 'Item substituted',
                      'expires_at': '2026-10-15T12:30:00Z',
                    },
                  ),
                ),
                200,
              );
            }
            if (request.url.path == '/api/admin/orders/701/status-history/') {
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'results': [
                    {
                      'status': 'RESTAURANT_DELIVERED',
                      'timestamp': '2026-10-15T10:15:00Z',
                    },
                  ],
                }),
                200,
              );
            }
            return http.Response('{}', 404);
          }),
        );

        await tester.pumpWidget(
          _wrapWithApp(api, const OrderDetailScreen(orderId: 701)),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('pending-change-request-panel')), findsOneWidget);
        expect(find.text('Awaiting customer payment'), findsOneWidget);
        expect(find.text('€20.00 -> €24.50'), findsOneWidget);
        expect(find.text('+€4.50'), findsOneWidget);
        expect(find.text('Item substituted'), findsOneWidget);

        expect(find.text('General Market'), findsWidgets);
        expect(find.text('Pickup location'), findsOneWidget);
        expect(find.text('Dropoff address'), findsNothing);
        expect(find.text('Unassigned'), findsNothing);
        expect(find.text('Delivery instructions'), findsNothing);
        expect(find.text('Delivery fee'), findsNothing);
        expect(find.text('Tip'), findsNothing);
        expect(find.text('Ready for pickup'), findsWidgets);

        expect(find.byKey(const Key('gift-card-declaration')), findsOneWidget);
        expect(find.text('Paid in full with gift card'), findsWidgets);
        expect(find.text('-€28.00'), findsOneWidget);
        expect(find.text('€28.00'), findsWidgets);
      },
    );

    testWidgets('OrderDetailScreen declares partial gift card split', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 1100);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final api = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/orders/702/') {
            return http.Response(
              jsonEncode(
                _baseOrderJson(
                  id: 702,
                  totalAmount: '30.00',
                  giftCardApplied: '10.00',
                  cashDue: '20.00',
                ),
              ),
              200,
            );
          }
          if (request.url.path == '/api/admin/orders/702/status-history/') {
            return http.Response(jsonEncode({'count': 0, 'results': []}), 200);
          }
          return http.Response('{}', 404);
        }),
      );

      await tester.pumpWidget(
        _wrapWithApp(api, const OrderDetailScreen(orderId: 702)),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('gift-card-declaration')), findsOneWidget);
      expect(find.text('Partial gift card'), findsWidgets);
      expect(find.text('-€10.00'), findsOneWidget);
      expect(find.text('Cash amount due'), findsOneWidget);
      expect(find.text('€20.00'), findsWidgets);
    });
  });

  group('A-M2 Mandatory email alignment and missing-email warning', () {
    testWidgets(
      'AddUserScreen validates email and routes email 409 onto email field',
      (tester) async {
        Map<String, dynamic>? posted;
        final api = ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/users/') {
              posted = jsonDecode(request.body) as Map<String, dynamic>;
              return http.Response(
                jsonEncode({
                  'detail': 'A user with this email already exists.',
                }),
                409,
              );
            }
            return http.Response('{}', 200);
          }),
        );

        await tester.pumpWidget(_wrapWithApp(api, const AddUserScreen()));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('add-user-role-restaurant')));
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('add-user-name')),
            matching: find.byType(TextField),
          ),
          'Owner One',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('add-user-phone')),
            matching: find.byType(TextField),
          ),
          '+32470000099',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('add-user-email')),
            matching: find.byType(TextField),
          ),
          'not-an-email',
        );
        await tester.ensureVisible(find.byKey(const Key('generate-password')));
        await tester.tap(find.byKey(const Key('generate-password')));
        await tester.ensureVisible(find.byKey(const Key('managed-form-submit')));
        await tester.tap(find.byKey(const Key('managed-form-submit')));
        await tester.pump();

        expect(find.text('Enter a valid email address.'), findsOneWidget);
        expect(posted, isNull);

        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('add-user-email')),
            matching: find.byType(TextField),
          ),
          'Owner.One@Example.COM',
        );
        await tester.tap(find.byKey(const Key('managed-form-submit')));
        await tester.pumpAndSettle();

        expect(posted?['email'], 'owner.one@example.com');
        expect(
          find.text('A user with this email already exists.'),
          findsWidgets,
        );
        expect(
          find.text('A user with this phone number already exists.'),
          findsNothing,
        );
      },
    );

    testWidgets('RestaurantDetailScreen warns when ownerNeedsEmail is true', (
      tester,
    ) async {
      final apiMissing = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/restaurants/7/') {
            return http.Response(
              jsonEncode({
                'id': 7,
                'owner_user': 70,
                'name': 'Cafe Seven',
                'phone': '+4300000007',
                'status': 'ACTIVE',
                'is_active': true,
                'store_type': 'GENERAL_MARKET',
                'min_order_amount': '0.00',
                'work_hours': {},
                'user': {
                  'id': 70,
                  'name': 'Owner Seven',
                  'phone': '+4300000007',
                  'email': null,
                  'needs_email': true,
                },
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
      );

      await tester.pumpWidget(
        _wrapWithApp(apiMissing, const RestaurantDetailScreen(restaurantId: 7)),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('missing-owner-email-warning')),
        findsOneWidget,
      );
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Not provided'), findsWidgets);
    });

    testWidgets('RestaurantDetailScreen displays ownerEmail when present', (
      tester,
    ) async {
      final apiPresent = ApiService(
        client: MockClient((request) async {
          if (request.url.path == '/api/admin/restaurants/8/') {
            return http.Response(
              jsonEncode({
                'id': 8,
                'owner_user': 71,
                'name': 'Cafe Eight',
                'phone': '+4300000008',
                'status': 'ACTIVE',
                'is_active': true,
                'store_type': 'RESTAURANT',
                'min_order_amount': '0.00',
                'work_hours': {},
                'user': {
                  'id': 71,
                  'name': 'Owner Eight',
                  'phone': '+4300000008',
                  'email': 'owner@market.example',
                  'needs_email': false,
                },
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
      );

      await tester.pumpWidget(
        _wrapWithApp(apiPresent, const RestaurantDetailScreen(restaurantId: 8)),
      );
      await tester.pumpAndSettle();

      expect(find.text('owner@market.example'), findsOneWidget);
      expect(find.byKey(const Key('missing-owner-email-warning')), findsNothing);
    });
  });
}
