import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/features/sessions/domain/device_session.dart';
import 'package:money_scribe/features/sessions/domain/security_event.dart';

/// Turns what the server sends about sessions and the security activity into
/// the types of the app. A value the app does not know yet (a platform, a way
/// of signing in, a reason a session ended, a kind of entry) is read as
/// "unknown" and shown with generic wording, so a newer server never breaks an
/// older app.
abstract final class SessionsWire {
  static SessionPlatform platform(api.PlatformEnum? wire) {
    return switch (wire) {
      api.PlatformEnum.android => SessionPlatform.android,
      api.PlatformEnum.ios => SessionPlatform.ios,
      api.PlatformEnum.web => SessionPlatform.web,
      api.PlatformEnum.$unknown || null => SessionPlatform.unknown,
    };
  }

  static SignInMethod method(api.SignInMethodEnum? wire) {
    return switch (wire) {
      api.SignInMethodEnum.password => SignInMethod.password,
      api.SignInMethodEnum.emailCode => SignInMethod.emailCode,
      api.SignInMethodEnum.deviceKey => SignInMethod.deviceKey,
      api.SignInMethodEnum.$unknown || null => SignInMethod.unknown,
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

  static DeviceSession session(api.SessionResponse wire) {
    return DeviceSession(
      id: wire.id,
      deviceId: wire.deviceId,
      deviceName: wire.deviceName,
      platform: platform(wire.platform),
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

  static SecurityEventType eventType(api.SecurityEventResponseTypeEnum wire) {
    return switch (wire) {
      api.SecurityEventResponseTypeEnum.signedIn => SecurityEventType.signedIn,
      api.SecurityEventResponseTypeEnum.signedOut => SecurityEventType.signedOut,
      api.SecurityEventResponseTypeEnum.sessionRevoked =>
        SecurityEventType.sessionRevoked,
      api.SecurityEventResponseTypeEnum.sessionLimitReached =>
        SecurityEventType.sessionLimitReached,
      api.SecurityEventResponseTypeEnum.passwordChanged =>
        SecurityEventType.passwordChanged,
      api.SecurityEventResponseTypeEnum.passwordReset =>
        SecurityEventType.passwordReset,
      api.SecurityEventResponseTypeEnum.emailChanged => SecurityEventType.emailChanged,
      api.SecurityEventResponseTypeEnum.deviceKeyAdded =>
        SecurityEventType.deviceKeyAdded,
      api.SecurityEventResponseTypeEnum.deviceKeyRemoved =>
        SecurityEventType.deviceKeyRemoved,
      api.SecurityEventResponseTypeEnum.tokenReuseDetected =>
        SecurityEventType.tokenReuseDetected,
      api.SecurityEventResponseTypeEnum.dataExported => SecurityEventType.dataExported,
      api.SecurityEventResponseTypeEnum.dataImported => SecurityEventType.dataImported,
      api.SecurityEventResponseTypeEnum.$unknown => SecurityEventType.unknown,
    };
  }

  static SecurityEvent event(api.SecurityEventResponse wire) {
    return SecurityEvent(
      id: wire.id,
      type: eventType(wire.type),
      occurredAt: wire.occurredAt,
      deviceName: wire.deviceName,
      platform: wire.platform == null ? null : platform(wire.platform),
      appVersion: wire.appVersion,
      signInMethod: wire.signInMethod == null
          ? null
          : method(wire.signInMethod),
      sessionId: wire.sessionId,
      kinds: wire.kinds ?? const [],
      count: wire.count,
    );
  }
}
