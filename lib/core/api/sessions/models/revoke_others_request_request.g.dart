// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoke_others_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RevokeOthersRequest$Request _$RevokeOthersRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['current_password'],
    disallowNullValues: const ['current_password'],
  );
  return RevokeOthersRequest$Request(
    currentPassword: json['current_password'] as String,
    additionalProperties:
        RevokeOthersRequest$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : RevokeOthersRequest$Request._readExtras(
            RevokeOthersRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RevokeOthersRequest$RequestToJson(
  RevokeOthersRequest$Request instance,
) => <String, dynamic>{'current_password': instance.currentPassword};
