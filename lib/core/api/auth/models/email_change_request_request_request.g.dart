// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_change_request_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailChangeRequestRequest$Request _$EmailChangeRequestRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email', 'current_password'],
    disallowNullValues: const ['email', 'current_password'],
  );
  return EmailChangeRequestRequest$Request(
    email: json['email'] as String,
    currentPassword: json['current_password'] as String,
    additionalProperties:
        EmailChangeRequestRequest$Request._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : EmailChangeRequestRequest$Request._readExtras(
            EmailChangeRequestRequest$Request._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$EmailChangeRequestRequest$RequestToJson(
  EmailChangeRequestRequest$Request instance,
) => <String, dynamic>{
  'email': instance.email,
  'current_password': instance.currentPassword,
};
