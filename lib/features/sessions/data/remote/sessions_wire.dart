import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/features/sessions/domain/device_session.dart';
import 'package:money_scribe/features/sessions/domain/security_event.dart';

/// Turns what the server sends about sessions and the security activity into
/// the types of the app. A value the app does not know yet (a platform, a way
/// of signing in, a reason a session ended, a kind of entry) is read as
/// "unknown" and shown with generic wording, so a newer server never breaks an
/// older app.
abstract final class SessionsWire {
  static SessionPlatform platform(String? wire) {
    return switch (wire) {
      'android' => SessionPlatform.android,
      'ios' => SessionPlatform.ios,
      'web' => SessionPlatform.web,
      _ => SessionPlatform.unknown,
    };
  }

  static SignInMethod method(api.SessionSignInMethod? wire) {
    final value = wire?.value;
    return switch (value) {
      'password' => SignInMethod.password,
      'email_code' => SignInMethod.emailCode,
      'device_key' => SignInMethod.deviceKey,
      _ => SignInMethod.unknown,
    };
  }

  static SessionEndReason? endReason(String? wire) {
    if (wire == null) return null;
    return switch (wire) {
      'signed_out' => SessionEndReason.signedOut,
      'revoked_by_user' => SessionEndReason.revokedByUser,
      'expired' => SessionEndReason.expired,
      'session_limit' => SessionEndReason.sessionLimit,
      'password_changed' => SessionEndReason.passwordChanged,
      'password_reset' => SessionEndReason.passwordReset,
      'email_changed' => SessionEndReason.emailChanged,
      'token_reuse' => SessionEndReason.tokenReuse,
      'replaced' => SessionEndReason.replaced,
      _ => SessionEndReason.unknown,
    };
  }

  static DeviceSession session(api.Session$Response wire) {
    return DeviceSession(
      id: wire.id,
      deviceId: wire.deviceId,
      deviceName: wire.deviceName,
      platform: platform(wire.platform?.value),
      osVersion: wire.osVersion,
      appVersion: wire.appVersion,
      signedInAt: wire.signedInAt,
      lastActiveAt: wire.lastActiveAt,
      expiresAt: wire.expiresAt,
      isCurrent: wire.isCurrent,
      signInMethod: method(wire.signInMethod),
      network: wire.network,
      endedAt: wire.endedAt,
      endReason: endReason(wire.endReason),
    );
  }

  static SecurityEventType eventType(api.SecurityEventType wire) {
    return switch (wire.value) {
      'signed_in' => SecurityEventType.signedIn,
      'signed_out' => SecurityEventType.signedOut,
      'session_revoked' => SecurityEventType.sessionRevoked,
      'session_limit_reached' => SecurityEventType.sessionLimitReached,
      'password_changed' => SecurityEventType.passwordChanged,
      'password_reset' => SecurityEventType.passwordReset,
      'email_changed' => SecurityEventType.emailChanged,
      'device_key_added' => SecurityEventType.deviceKeyAdded,
      'device_key_removed' => SecurityEventType.deviceKeyRemoved,
      'token_reuse_detected' => SecurityEventType.tokenReuseDetected,
      'data_exported' => SecurityEventType.dataExported,
      'data_imported' => SecurityEventType.dataImported,
      _ => SecurityEventType.unknown,
    };
  }

  static SecurityEvent event(api.SecurityEvent$Response wire) {
    return SecurityEvent(
      id: wire.id,
      type: eventType(wire.type),
      occurredAt: wire.occurredAt,
      deviceName: wire.deviceName,
      platform: wire.platform == null ? null : platform(wire.platform.value),
      appVersion: wire.appVersion,
      signInMethod: wire.signInMethod == null
          ? null
          : method(api.SessionSignInMethod(wire.signInMethod!.value)),
      sessionId: wire.sessionId,
      kinds: wire.kinds ?? const [],
      count: wire.count,
    );
  }
}
