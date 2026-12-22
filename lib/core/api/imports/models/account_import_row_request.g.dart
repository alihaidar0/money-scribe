// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_import_row_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountImportRowRequest _$AccountImportRowRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['row', 'name', 'kind'],
    disallowNullValues: const ['row', 'name', 'kind'],
  );
  return AccountImportRowRequest(
    row: AccountImportRowRequest._read_row(json['row']),
    name: json['name'] as String,
    kind: AccountImportRowRequest._read_kind(json['kind']),
    additionalProperties:
        AccountImportRowRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : AccountImportRowRequest._readExtras(
            AccountImportRowRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$AccountImportRowRequestToJson(
  AccountImportRowRequest instance,
) => <String, dynamic>{
  'row': ?AccountImportRowRequest._write_row(instance.row),
  'name': instance.name,
  'kind': ?AccountImportRowRequest._write_kind(instance.kind),
};
