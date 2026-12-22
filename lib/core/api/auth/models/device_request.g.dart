// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceRequest _$DeviceRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['device_id', 'device_name', 'platform', 'app_version'],
    disallowNullValues: const [
      'device_id',
      'device_name',
      'platform',
      'os_version',
      'app_version',
    ],
  );
  return DeviceRequest(
    deviceId: json['device_id'] as String,
    deviceName: json['device_name'] as String,
    platform: DeviceRequest._read_platform(json['platform']),
    osVersion: DeviceRequest._presentValue(json, 'os_version') == null
        ? ""
        : DeviceRequest._read_osVersion(
            DeviceRequest._presentValue(json, 'os_version') as Object,
          ),
    appVersion: json['app_version'] as String,
    additionalProperties:
        DeviceRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceRequest._readExtras(
            DeviceRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceRequestToJson(DeviceRequest instance) =>
    <String, dynamic>{
      'device_id': instance.deviceId,
      'device_name': instance.deviceName,
      'platform': ?DeviceRequest._write_platform(instance.platform),
      'os_version': ?DeviceRequest._write_osVersion(instance.osVersion),
      'app_version': instance.appVersion,
    };
