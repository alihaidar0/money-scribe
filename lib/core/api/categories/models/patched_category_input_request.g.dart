// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_category_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedCategoryInputRequest _$PatchedCategoryInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['name', 'icon']);
  return PatchedCategoryInputRequest(
    name: json['name'] as String?,
    icon: PatchedCategoryInputRequest._read_icon(json['icon']),
    additionalProperties:
        PatchedCategoryInputRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedCategoryInputRequest._readExtras(
            PatchedCategoryInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedCategoryInputRequestToJson(
  PatchedCategoryInputRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'icon': ?PatchedCategoryInputRequest._write_icon(instance.icon),
};
