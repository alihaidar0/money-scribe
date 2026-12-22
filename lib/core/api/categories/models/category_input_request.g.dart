// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryInputRequest _$CategoryInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'icon'],
    disallowNullValues: const ['name', 'icon'],
  );
  return CategoryInputRequest(
    name: json['name'] as String,
    icon: CategoryInputRequest._read_icon(json['icon']),
    additionalProperties:
        CategoryInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CategoryInputRequest._readExtras(
            CategoryInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CategoryInputRequestToJson(
  CategoryInputRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'icon': ?CategoryInputRequest._write_icon(instance.icon),
};
