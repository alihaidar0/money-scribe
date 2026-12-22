// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_register_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyRegisterRequest$Response _$DeviceKeyRegisterRequest$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'public_key',
      'algorithm',
      'challenge_id',
      'signature',
    ],
    disallowNullValues: const [
      'public_key',
      'algorithm',
      'challenge_id',
      'signature',
    ],
  );
  return DeviceKeyRegisterRequest$Response(
    publicKey: json['public_key'] as String,
    algorithm: DeviceKeyRegisterRequest$Response._read_algorithm(
      json['algorithm'],
    ),
    challengeId: json['challenge_id'] as String,
    signature: json['signature'] as String,
    attestationChain: (json['attestation_chain'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    additionalProperties:
        DeviceKeyRegisterRequest$Response._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : DeviceKeyRegisterRequest$Response._readExtras(
            DeviceKeyRegisterRequest$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyRegisterRequest$ResponseToJson(
  DeviceKeyRegisterRequest$Response instance,
) => <String, dynamic>{
  'public_key': instance.publicKey,
  'algorithm': ?DeviceKeyRegisterRequest$Response._write_algorithm(
    instance.algorithm,
  ),
  'challenge_id': instance.challengeId,
  'signature': instance.signature,
  'attestation_chain': ?instance.attestationChain,
};
