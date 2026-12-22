// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_register_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyRegisterRequest$Request _$DeviceKeyRegisterRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'current_password',
      'public_key',
      'algorithm',
      'challenge_id',
      'signature',
    ],
    disallowNullValues: const [
      'current_password',
      'public_key',
      'algorithm',
      'challenge_id',
      'signature',
    ],
  );
  return DeviceKeyRegisterRequest$Request(
    currentPassword: json['current_password'] as String,
    publicKey: json['public_key'] as String,
    algorithm: DeviceKeyRegisterRequest$Request._read_algorithm(
      json['algorithm'],
    ),
    challengeId: json['challenge_id'] as String,
    signature: json['signature'] as String,
    attestationChain: (json['attestation_chain'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    additionalProperties:
        DeviceKeyRegisterRequest$Request._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : DeviceKeyRegisterRequest$Request._readExtras(
            DeviceKeyRegisterRequest$Request._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyRegisterRequest$RequestToJson(
  DeviceKeyRegisterRequest$Request instance,
) => <String, dynamic>{
  'current_password': instance.currentPassword,
  'public_key': instance.publicKey,
  'algorithm': ?DeviceKeyRegisterRequest$Request._write_algorithm(
    instance.algorithm,
  ),
  'challenge_id': instance.challengeId,
  'signature': instance.signature,
  'attestation_chain': ?instance.attestationChain,
};
