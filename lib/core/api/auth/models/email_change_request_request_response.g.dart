// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_change_request_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailChangeRequestRequest$Response _$EmailChangeRequestRequest$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email'],
    disallowNullValues: const ['email'],
  );
  return EmailChangeRequestRequest$Response(
    email: json['email'] as String,
    additionalProperties:
        EmailChangeRequestRequest$Response._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : EmailChangeRequestRequest$Response._readExtras(
            EmailChangeRequestRequest$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$EmailChangeRequestRequest$ResponseToJson(
  EmailChangeRequestRequest$Response instance,
) => <String, dynamic>{'email': instance.email};
