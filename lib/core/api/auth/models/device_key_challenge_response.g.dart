// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_challenge_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyChallengeResponse _$DeviceKeyChallengeResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['challenge_id', 'challenge', 'expires_in'],
    disallowNullValues: const ['challenge_id', 'challenge', 'expires_in'],
  );
  return DeviceKeyChallengeResponse(
    challengeId: json['challenge_id'] as String,
    challenge: json['challenge'] as String,
    expiresIn: DeviceKeyChallengeResponse._read_expiresIn(json['expires_in']),
    additionalProperties:
        DeviceKeyChallengeResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKeyChallengeResponse._readExtras(
            DeviceKeyChallengeResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyChallengeResponseToJson(
  DeviceKeyChallengeResponse instance,
) => <String, dynamic>{
  'challenge_id': instance.challengeId,
  'challenge': instance.challenge,
  'expires_in': ?DeviceKeyChallengeResponse._write_expiresIn(
    instance.expiresIn,
  ),
};
