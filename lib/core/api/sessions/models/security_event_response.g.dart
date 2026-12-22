// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_event_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SecurityEvent$Response _$SecurityEvent$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'type',
      'occurred_at',
      'device_name',
      'platform',
      'app_version',
      'sign_in_method',
      'session_id',
      'kinds',
      'count',
    ],
    disallowNullValues: const ['id', 'occurred_at'],
  );
  return SecurityEvent$Response(
    id: json['id'] as String,
    type: SecurityEvent$Response._read_type(json['type']),
    occurredAt: SecurityEvent$Response._read_occurredAt(json['occurred_at']),
    deviceName: json['device_name'] as String?,
    platform: SecurityEvent$Response._read_platform(json['platform']),
    appVersion: json['app_version'] as String?,
    signInMethod: SecurityEvent$Response._read_signInMethod(
      json['sign_in_method'],
    ),
    sessionId: json['session_id'] as String?,
    kinds: (json['kinds'] as List<dynamic>?)?.map((e) => e as String).toList(),
    count: SecurityEvent$Response._read_count(json['count']),
    additionalProperties:
        SecurityEvent$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : SecurityEvent$Response._readExtras(
            SecurityEvent$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SecurityEvent$ResponseToJson(
  SecurityEvent$Response instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': SecurityEvent$Response._write_type(instance.type),
  'occurred_at': ?SecurityEvent$Response._write_occurredAt(instance.occurredAt),
  'device_name': instance.deviceName,
  'platform': SecurityEvent$Response._write_platform(instance.platform),
  'app_version': instance.appVersion,
  'sign_in_method': SecurityEvent$Response._write_signInMethod(
    instance.signInMethod,
  ),
  'session_id': instance.sessionId,
  'kinds': instance.kinds,
  'count': SecurityEvent$Response._write_count(instance.count),
};
