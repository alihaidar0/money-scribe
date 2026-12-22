// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account$Response _$Account$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'kind',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'name',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return Account$Response(
    id: json['id'] as String,
    name: json['name'] as String,
    kind: Account$Response._read_kind(json['kind']),
    version: Account$Response._read_version(json['version']),
    createdAt: Account$Response._read_createdAt(json['created_at']),
    updatedAt: Account$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Account$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Account$Response._readExtras(
            Account$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Account$ResponseToJson(Account$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'kind': Account$Response._write_kind(instance.kind),
      'version': ?Account$Response._write_version(instance.version),
      'created_at': ?Account$Response._write_createdAt(instance.createdAt),
      'updated_at': ?Account$Response._write_updatedAt(instance.updatedAt),
    };
