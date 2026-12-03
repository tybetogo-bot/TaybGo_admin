import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:taybgoadmin/core/config/env_config.dart';
import 'package:taybgoadmin/core/l10n/app_localizations.dart';
import 'package:taybgoadmin/core/providers/admin_provider.dart';
import 'package:taybgoadmin/core/services/api_service.dart';
import 'package:taybgoadmin/features/approvals/driver_request_detail_screen.dart';
import 'package:taybgoadmin/features/drivers/driver_profile_screen.dart';

Widget _wrapWithApp(AdminProvider provider, Widget home) {
  return ChangeNotifierProvider.value(
    value: provider,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

void main() {
  setUp(() => EnvConfig.init(env: Environment.dev));

  testWidgets(
    'DriverProfileScreen shows missing email warning only when driver email is absent',
    (tester) async {
      String? currentEmail = '';
      final provider = AdminProvider(
        apiService: ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/drivers/42/') {
              return http.Response(
                jsonEncode({
                  'id': 42,
                  'name': 'Tariq Driver',
                  'phone': '+43660123456',
                  'email': currentEmail,
                  'status': 'APPROVED',
                  'vehicle_type': 'CAR',
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        ),
      );

      await tester.pumpWidget(
        _wrapWithApp(
          provider,
          const DriverProfileScreen(
            driverId: 42,
            driverName: 'Tariq Driver',
            driverPhone: '+43660123456',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('missing-driver-email-warning')),
        findsOneWidget,
      );

      currentEmail = 'tariq@example.com';
      await provider.fetchDriverProfile(42);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('missing-driver-email-warning')),
        findsNothing,
      );
      expect(find.text('tariq@example.com'), findsOneWidget);
    },
  );

  testWidgets(
    'DriverRequestDetailScreen shows missing email warning only when driver email is absent',
    (tester) async {
      String? currentEmail;
      final provider = AdminProvider(
        apiService: ApiService(
          client: MockClient((request) async {
            if (request.url.path == '/api/admin/drivers/verification-queue/') {
              return http.Response(
                jsonEncode({
                  'count': 1,
                  'results': [
                    {
                      'id': 77,
                      'user_id': 77,
                      'name': 'Nadia Applicant',
                      'phone': '+43660999888',
                      'email': currentEmail,
                      'status': 'PENDING',
                      'vehicle_type': 'BIKE',
                    },
                  ],
                }),
                200,
              );
            }
            return http.Response('{}', 200);
          }),
        ),
      );

      await tester.pumpWidget(
        _wrapWithApp(
          provider,
          const DriverRequestDetailScreen(
            driverId: 77,
            driverName: 'Nadia Applicant',
            driverPhone: '+43660999888',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('missing-driver-email-warning')),
        findsOneWidget,
      );

      currentEmail = 'nadia@example.com';
      await provider.fetchDriverRequestProfile(77);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('missing-driver-email-warning')),
        findsNothing,
      );
      expect(find.text('nadia@example.com'), findsOneWidget);
    },
  );
}
