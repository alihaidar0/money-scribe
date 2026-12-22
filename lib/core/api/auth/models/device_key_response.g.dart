// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKey$Response _$DeviceKey$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'device_id',
      'device_name',
      'platform',
      'attested',
      'is_current',
      'created_at',
      'last_used_at',
      'expires_at',
    ],
    disallowNullValues: const [
      'id',
      'device_id',
      'device_name',
      'attested',
      'is_current',
      'created_at',
      'expires_at',
    ],
  );
  return DeviceKey$Response(
    id: json['id'] as String,
    deviceId: json['device_id'] as String,
    deviceName: json['device_name'] as String,
    platform: DeviceKey$Response._read_platform(json['platform']),
    attested: json['attested'] as bool,
    isCurrent: json['is_current'] as bool,
    createdAt: DeviceKey$Response._read_createdAt(json['created_at']),
    lastUsedAt: DeviceKey$Response._read_lastUsedAt(json['last_used_at']),
    expiresAt: DeviceKey$Response._read_expiresAt(json['expires_at']),
    additionalProperties:
        DeviceKey$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKey$Response._readExtras(
            DeviceKey$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKey$ResponseToJson(DeviceKey$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'device_id': instance.deviceId,
      'device_name': instance.deviceName,
      'platform': DeviceKey$Response._write_platform(instance.platform),
      'attested': instance.attested,
      'is_current': instance.isCurrent,
      'created_at': ?DeviceKey$Response._write_createdAt(instance.createdAt),
      'last_used_at': DeviceKey$Response._write_lastUsedAt(instance.lastUsedAt),
      'expires_at': ?DeviceKey$Response._write_expiresAt(instance.expiresAt),
    };
