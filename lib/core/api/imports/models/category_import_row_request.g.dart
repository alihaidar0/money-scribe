// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_import_row_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryImportRowRequest _$CategoryImportRowRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['row', 'name', 'icon'],
    disallowNullValues: const ['row', 'name', 'icon'],
  );
  return CategoryImportRowRequest(
    row: CategoryImportRowRequest._read_row(json['row']),
    name: json['name'] as String,
    icon: CategoryImportRowRequest._read_icon(json['icon']),
    additionalProperties:
        CategoryImportRowRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CategoryImportRowRequest._readExtras(
            CategoryImportRowRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CategoryImportRowRequestToJson(
  CategoryImportRowRequest instance,
) => <String, dynamic>{
  'row': ?CategoryImportRowRequest._write_row(instance.row),
  'name': instance.name,
  'icon': ?CategoryImportRowRequest._write_icon(instance.icon),
};
