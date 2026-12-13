@Tags(['supabase'])
library;

import 'dart:io';

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

/// Registration and sign-in against the local Supabase.
///
/// Run with `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
/// Deleting an account needs the Edge Function, which the Deno integration
/// test in `supabase/functions/account-delete` covers.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

SupabaseAccountService _service() => SupabaseAccountService(
      SupabaseClient(
        _url!,
        _anonKey!,
        authOptions: const AuthClientOptions(
          autoRefreshToken: false,
          authFlowType: AuthFlowType.implicit,
        ),
      ),
    );

void main() {
  final skip = _url == null || _anonKey == null
      ? 'needs SUPABASE_URL and SUPABASE_ANON_KEY'
      : null;

  String newEmail() => 'account-${const Uuid().v4()}@example.com';
  const password = 'long-enough-password';

  test(
    'registers, signs out and signs in again',
    () async {
      final service = _service();
      final email = newEmail();

      final registered =
          await service.register(email: email, password: password);
      expect(registered?.email, email);
      expect(service.current?.email, email);

      await service.signOut();
      expect(service.current, isNull);

      final signedIn = await service.signIn(email: email, password: password);
      expect(signedIn.id, registered?.id);
    },
    skip: skip,
  );

  test(
    'maps wrong passwords and taken addresses',
    () async {
      final service = _service();
      final email = newEmail();
      await service.register(email: email, password: password);
      await service.signOut();

      await expectLater(
        service.signIn(email: email, password: 'wrong-password'),
        throwsA(
          isA<AccountException>().having(
            (e) => e.error,
            'error',
            AccountError.invalidCredentials,
          ),
        ),
      );
      await expectLater(
        _service().register(email: email, password: password),
        throwsA(
          isA<AccountException>()
              .having((e) => e.error, 'error', AccountError.emailTaken),
        ),
      );
    },
    skip: skip,
  );

  test(
    'deleting needs a signed-in account',
    () async {
      await expectLater(
        _service().deleteAccount(),
        throwsA(
          isA<AccountException>()
              .having((e) => e.error, 'error', AccountError.notSignedIn),
        ),
      );
    },
    skip: skip,
  );

  test('an unreachable server is reported as a network problem', () async {
    final service = SupabaseAccountService(
      SupabaseClient(
        'http://127.0.0.1:9',
        'key',
        authOptions: const AuthClientOptions(
          autoRefreshToken: false,
          authFlowType: AuthFlowType.implicit,
        ),
      ),
    );

    await expectLater(
      service.signIn(email: 'a@example.com', password: password),
      throwsA(
        isA<AccountException>()
            .having((e) => e.error, 'error', AccountError.network),
      ),
    );
  });
}
