// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoke_others_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RevokeOthersResult$Response _$RevokeOthersResult$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['ended', 'device_keys_removed'],
    disallowNullValues: const ['ended', 'device_keys_removed'],
  );
  return RevokeOthersResult$Response(
    ended: RevokeOthersResult$Response._read_ended(json['ended']),
    deviceKeysRemoved: RevokeOthersResult$Response._read_deviceKeysRemoved(
      json['device_keys_removed'],
    ),
    additionalProperties:
        RevokeOthersResult$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : RevokeOthersResult$Response._readExtras(
            RevokeOthersResult$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RevokeOthersResult$ResponseToJson(
  RevokeOthersResult$Response instance,
) => <String, dynamic>{
  'ended': ?RevokeOthersResult$Response._write_ended(instance.ended),
  'device_keys_removed': ?RevokeOthersResult$Response._write_deviceKeysRemoved(
    instance.deviceKeysRemoved,
  ),
};
