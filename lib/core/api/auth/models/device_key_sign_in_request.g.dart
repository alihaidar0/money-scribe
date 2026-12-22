// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_sign_in_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeySignInRequest _$DeviceKeySignInRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['challenge_id', 'signature', 'device'],
    disallowNullValues: const [
      'language',
      'time_zone',
      'challenge_id',
      'signature',
      'device',
    ],
  );
  return DeviceKeySignInRequest(
    language: DeviceKeySignInRequest._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    challengeId: json['challenge_id'] as String,
    signature: json['signature'] as String,
    device: DeviceRequest.fromJson(json['device'] as Map<String, dynamic>),
    additionalProperties:
        DeviceKeySignInRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKeySignInRequest._readExtras(
            DeviceKeySignInRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKeySignInRequestToJson(
  DeviceKeySignInRequest instance,
) => <String, dynamic>{
  'language': ?DeviceKeySignInRequest._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'challenge_id': instance.challengeId,
  'signature': instance.signature,
  'device': instance.device.toJson(),
};
