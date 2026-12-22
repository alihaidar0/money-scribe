// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_confirm_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordResetConfirmRequest$Request
_$PasswordResetConfirmRequest$RequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['reset_token', 'password'],
    disallowNullValues: const ['reset_token', 'password'],
  );
  return PasswordResetConfirmRequest$Request(
    resetToken: json['reset_token'] as String,
    password: json['password'] as String,
    additionalProperties:
        PasswordResetConfirmRequest$Request._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PasswordResetConfirmRequest$Request._readExtras(
            PasswordResetConfirmRequest$Request._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PasswordResetConfirmRequest$RequestToJson(
  PasswordResetConfirmRequest$Request instance,
) => <String, dynamic>{
  'reset_token': instance.resetToken,
  'password': instance.password,
};
