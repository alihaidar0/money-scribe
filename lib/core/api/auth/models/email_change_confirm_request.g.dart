// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_change_confirm_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailChangeConfirmRequest _$EmailChangeConfirmRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['code'],
    disallowNullValues: const ['code'],
  );
  return EmailChangeConfirmRequest(
    code: json['code'] as String,
    additionalProperties:
        EmailChangeConfirmRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : EmailChangeConfirmRequest._readExtras(
            EmailChangeConfirmRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EmailChangeConfirmRequestToJson(
  EmailChangeConfirmRequest instance,
) => <String, dynamic>{'code': instance.code};
