// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordResetRequestRequest _$PasswordResetRequestRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email'],
    disallowNullValues: const ['email'],
  );
  return PasswordResetRequestRequest(
    email: json['email'] as String,
    additionalProperties:
        PasswordResetRequestRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PasswordResetRequestRequest._readExtras(
            PasswordResetRequestRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PasswordResetRequestRequestToJson(
  PasswordResetRequestRequest instance,
) => <String, dynamic>{'email': instance.email};
