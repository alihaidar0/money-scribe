// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category$Response _$Category$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'icon',
      'kind',
      'is_custom',
      'key',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'name',
      'icon',
      'is_custom',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return Category$Response(
    id: json['id'] as String,
    name: json['name'] as String,
    icon: json['icon'] as String,
    kind: Category$Response._read_kind(json['kind']),
    isCustom: json['is_custom'] as bool,
    key: json['key'] as String?,
    version: Category$Response._read_version(json['version']),
    createdAt: Category$Response._read_createdAt(json['created_at']),
    updatedAt: Category$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Category$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Category$Response._readExtras(
            Category$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Category$ResponseToJson(Category$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'kind': Category$Response._write_kind(instance.kind),
      'is_custom': instance.isCustom,
      'key': instance.key,
      'version': ?Category$Response._write_version(instance.version),
      'created_at': ?Category$Response._write_createdAt(instance.createdAt),
      'updated_at': ?Category$Response._write_updatedAt(instance.updatedAt),
    };
