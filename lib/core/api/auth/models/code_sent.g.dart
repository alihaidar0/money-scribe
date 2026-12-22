// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code_sent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CodeSent _$CodeSentFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['code_expires_in', 'resend_available_in'],
    disallowNullValues: const ['code_expires_in', 'resend_available_in'],
  );
  return CodeSent(
    codeExpiresIn: CodeSent._read_codeExpiresIn(json['code_expires_in']),
    resendAvailableIn: CodeSent._read_resendAvailableIn(
      json['resend_available_in'],
    ),
    additionalProperties: CodeSent._extras(json, 'additionalProperties') == null
        ? const {}
        : CodeSent._readExtras(CodeSent._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$CodeSentToJson(CodeSent instance) => <String, dynamic>{
  'code_expires_in': ?CodeSent._write_codeExpiresIn(instance.codeExpiresIn),
  'resend_available_in': ?CodeSent._write_resendAvailableIn(
    instance.resendAvailableIn,
  ),
};
