// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Session$Response _$Session$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'device_id',
      'device_name',
      'platform',
      'os_version',
      'app_version',
      'signed_in_at',
      'last_active_at',
      'expires_at',
      'is_current',
      'sign_in_method',
      'network',
      'ended_at',
      'end_reason',
    ],
    disallowNullValues: const [
      'id',
      'device_id',
      'device_name',
      'os_version',
      'app_version',
      'signed_in_at',
      'last_active_at',
      'expires_at',
      'is_current',
    ],
  );
  return Session$Response(
    id: json['id'] as String,
    deviceId: json['device_id'] as String,
    deviceName: json['device_name'] as String,
    platform: Session$Response._read_platform(json['platform']),
    osVersion: json['os_version'] as String,
    appVersion: json['app_version'] as String,
    signedInAt: Session$Response._read_signedInAt(json['signed_in_at']),
    lastActiveAt: Session$Response._read_lastActiveAt(json['last_active_at']),
    expiresAt: Session$Response._read_expiresAt(json['expires_at']),
    isCurrent: json['is_current'] as bool,
    signInMethod: Session$Response._read_signInMethod(json['sign_in_method']),
    network: json['network'] as String?,
    endedAt: Session$Response._read_endedAt(json['ended_at']),
    endReason: json['end_reason'] as String?,
    additionalProperties:
        Session$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Session$Response._readExtras(
            Session$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Session$ResponseToJson(
  Session$Response instance,
) => <String, dynamic>{
  'id': instance.id,
  'device_id': instance.deviceId,
  'device_name': instance.deviceName,
  'platform': Session$Response._write_platform(instance.platform),
  'os_version': instance.osVersion,
  'app_version': instance.appVersion,
  'signed_in_at': ?Session$Response._write_signedInAt(instance.signedInAt),
  'last_active_at': ?Session$Response._write_lastActiveAt(
    instance.lastActiveAt,
  ),
  'expires_at': ?Session$Response._write_expiresAt(instance.expiresAt),
  'is_current': instance.isCurrent,
  'sign_in_method': Session$Response._write_signInMethod(instance.signInMethod),
  'network': instance.network,
  'ended_at': Session$Response._write_endedAt(instance.endedAt),
  'end_reason': instance.endReason,
};
