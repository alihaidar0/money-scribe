// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_challenge_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyChallengeRequest _$DeviceKeyChallengeRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['device_id'],
    disallowNullValues: const ['device_id'],
  );
  return DeviceKeyChallengeRequest(
    deviceId: json['device_id'] as String,
    additionalProperties:
        DeviceKeyChallengeRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKeyChallengeRequest._readExtras(
            DeviceKeyChallengeRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyChallengeRequestToJson(
  DeviceKeyChallengeRequest instance,
) => <String, dynamic>{'device_id': instance.deviceId};
