// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_account_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteAccountRequest$Request _$DeleteAccountRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['password'],
    disallowNullValues: const ['password'],
  );
  return DeleteAccountRequest$Request(
    password: json['password'] as String,
    additionalProperties:
        DeleteAccountRequest$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : DeleteAccountRequest$Request._readExtras(
            DeleteAccountRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeleteAccountRequest$RequestToJson(
  DeleteAccountRequest$Request instance,
) => <String, dynamic>{'password': instance.password};
