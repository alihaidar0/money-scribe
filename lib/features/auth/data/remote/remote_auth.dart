import 'package:dio/dio.dart';
import 'package:money_scribe/core/api/exports.dart';
import 'package:money_scribe/core/device/device_info.dart';
import 'package:money_scribe/core/device/time_zone_source.dart';
import 'package:money_scribe/core/environment/api_config.dart';
import 'package:money_scribe/core/network/dio_factory.dart';
import 'package:money_scribe/core/network/last_failure.dart';
import 'package:money_scribe/core/network/slow_request_monitor.dart';
import 'package:money_scribe/core/network/token_store.dart';
import 'package:money_scribe/core/storage/secure_value_store.dart';
import 'package:money_scribe/core/time/clock.dart';
import 'package:money_scribe/features/auth/data/remote/remote_auth_repository.dart';
import 'package:money_scribe/features/auth/data/remote/remote_device_key_repository.dart';
import 'package:money_scribe/features/auth/domain/device_key_store.dart';

/// The paths of the calls that carry no access token: the ones that start or
/// end a Session$Response, or ask for a code. Every other path of the API does.
const authPublicPaths = {
  '/api/v1/auth/register/',
  '/api/v1/auth/verify-email/',
  '/api/v1/auth/resend-code/',
  '/api/v1/auth/sign-in/',
  '/api/v1/auth/refresh/',
  '/api/v1/auth/sign-out/',
  '/api/v1/auth/device-keys/challenge/',
  '/api/v1/auth/device-keys/sign-in/',
  '/api/v1/auth/password-reset/request/',
  '/api/v1/auth/password-reset/verify/',
  '/api/v1/auth/password-reset/confirm/',
};

/// The real authentication, built from the pieces it needs: the account
/// repository, the fingerprint sign-in, and the HTTP client that keeps the
/// Session$Response alive for the features that follow.
final class RemoteAuth {
  const new _({
    required this.repository,
    required this.deviceKeys,
    required this.dio,
  });

  /// Wires the repository and the client to each other: the client renews the
  /// Session$Response through the repository, and the repository hears when the server
  /// ended it. A [monitor] watches every request, and a [lastFailure] notes
  /// every failed answer. [httpAdapter] replaces the network, for tests.
  factory create({
    required ApiConfig config,
    required TokenStore tokens,
    required DeviceInfoSource device,
    required TimeZoneSource timeZone,
    required String Function() language,
    required DeviceKeyStore deviceKeyStore,
    required SecureValueStore secureStore,
    Clock clock = const SystemClock(),
    SlowRequestMonitor? monitor,
    LastFailure? lastFailure,
    HttpClientAdapter? httpAdapter,
  }) {
    final plain = createPlainDio(
      config,
      monitor: monitor,
      lastFailure: lastFailure,
    );
    late final RemoteAuthRepository repository;
    final dio = createAuthenticatedDio(
      config: config,
      tokens: tokens,
      refresh: (refreshToken) => repository.refreshSession(refreshToken),
      needsAuth: (options) => !authPublicPaths.contains(options.path),
      onSessionEnded: (code) => repository.sessionEnded(code),
      monitor: monitor,
      lastFailure: lastFailure,
    );
    if (httpAdapter != null) {
      final adapter = monitor == null
          ? httpAdapter
          : MonitoredHttpAdapter(httpAdapter, monitor);
      plain.httpClientAdapter = adapter;
      dio.httpClientAdapter = adapter;
    }
    repository = RemoteAuthRepository(
      plain: AuthClient(plain),
      authenticated: AuthClient(dio),
      tokens: tokens,
      device: device,
      timeZone: timeZone,
      language: language,
      clock: clock,
    );
    final deviceKeys = RemoteDeviceKeyRepository(
      plain: AuthClient(plain),
      authenticated: AuthClient(dio),
      store: deviceKeyStore,
      secure: secureStore,
      device: device,
      timeZone: timeZone,
      language: language,
      auth: repository,
      startSession: repository.startSessionFrom,
    );
    return RemoteAuth._(
      repository: repository,
      deviceKeys: deviceKeys,
      dio: dio,
    );
  }

  /// The account on the server.
  final RemoteAuthRepository repository;

  /// Signing in with the fingerprint of the phone.
  final RemoteDeviceKeyRepository deviceKeys;

  /// The Dio of the whole app: it sends the access token and renews it. A
  /// feature builds its generated client on it.
  final Dio dio;
}
