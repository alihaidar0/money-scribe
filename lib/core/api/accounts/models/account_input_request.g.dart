// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountInputRequest _$AccountInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'kind'],
    disallowNullValues: const ['name', 'kind'],
  );
  return AccountInputRequest(
    name: json['name'] as String,
    kind: AccountInputRequest._read_kind(json['kind']),
    additionalProperties:
        AccountInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : AccountInputRequest._readExtras(
            AccountInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$AccountInputRequestToJson(
  AccountInputRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'kind': ?AccountInputRequest._write_kind(instance.kind),
};
