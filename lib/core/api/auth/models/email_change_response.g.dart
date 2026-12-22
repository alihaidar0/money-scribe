// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_change_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailChangeResponse _$EmailChangeResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['code_expires_in', 'resend_available_in', 'email'],
    disallowNullValues: const [
      'code_expires_in',
      'resend_available_in',
      'email',
    ],
  );
  return EmailChangeResponse(
    codeExpiresIn: EmailChangeResponse._read_codeExpiresIn(
      json['code_expires_in'],
    ),
    resendAvailableIn: EmailChangeResponse._read_resendAvailableIn(
      json['resend_available_in'],
    ),
    email: json['email'] as String,
    additionalProperties:
        EmailChangeResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : EmailChangeResponse._readExtras(
            EmailChangeResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EmailChangeResponseToJson(
  EmailChangeResponse instance,
) => <String, dynamic>{
  'code_expires_in': ?EmailChangeResponse._write_codeExpiresIn(
    instance.codeExpiresIn,
  ),
  'resend_available_in': ?EmailChangeResponse._write_resendAvailableIn(
    instance.resendAvailableIn,
  ),
  'email': instance.email,
};
