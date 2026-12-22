// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_code_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResendCodeRequest _$ResendCodeRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['email'],
    disallowNullValues: const ['email'],
  );
  return ResendCodeRequest(
    email: json['email'] as String,
    additionalProperties:
        ResendCodeRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : ResendCodeRequest._readExtras(
            ResendCodeRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ResendCodeRequestToJson(ResendCodeRequest instance) =>
    <String, dynamic>{'email': instance.email};
