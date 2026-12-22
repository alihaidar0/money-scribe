// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_verify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordResetVerifyRequest _$PasswordResetVerifyRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email', 'code'],
    disallowNullValues: const ['email', 'code'],
  );
  return PasswordResetVerifyRequest(
    email: json['email'] as String,
    code: json['code'] as String,
    additionalProperties:
        PasswordResetVerifyRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PasswordResetVerifyRequest._readExtras(
            PasswordResetVerifyRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PasswordResetVerifyRequestToJson(
  PasswordResetVerifyRequest instance,
) => <String, dynamic>{'email': instance.email, 'code': instance.code};
