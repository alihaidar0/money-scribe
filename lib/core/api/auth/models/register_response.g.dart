// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponse _$RegisterResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['code_expires_in', 'resend_available_in', 'email'],
    disallowNullValues: const [
      'code_expires_in',
      'resend_available_in',
      'email',
    ],
  );
  return RegisterResponse(
    codeExpiresIn: RegisterResponse._read_codeExpiresIn(
      json['code_expires_in'],
    ),
    resendAvailableIn: RegisterResponse._read_resendAvailableIn(
      json['resend_available_in'],
    ),
    email: json['email'] as String,
    additionalProperties:
        RegisterResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : RegisterResponse._readExtras(
            RegisterResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RegisterResponseToJson(RegisterResponse instance) =>
    <String, dynamic>{
      'code_expires_in': ?RegisterResponse._write_codeExpiresIn(
        instance.codeExpiresIn,
      ),
      'resend_available_in': ?RegisterResponse._write_resendAvailableIn(
        instance.resendAvailableIn,
      ),
      'email': instance.email,
    };
