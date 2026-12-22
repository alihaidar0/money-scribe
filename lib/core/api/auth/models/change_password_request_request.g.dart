// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordRequest$Request _$ChangePasswordRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['current_password', 'password'],
    disallowNullValues: const ['current_password', 'password'],
  );
  return ChangePasswordRequest$Request(
    currentPassword: json['current_password'] as String,
    password: json['password'] as String,
    additionalProperties:
        ChangePasswordRequest$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : ChangePasswordRequest$Request._readExtras(
            ChangePasswordRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ChangePasswordRequest$RequestToJson(
  ChangePasswordRequest$Request instance,
) => <String, dynamic>{
  'current_password': instance.currentPassword,
  'password': instance.password,
};
