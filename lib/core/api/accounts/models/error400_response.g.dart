// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error400_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Error400Response _$Error400ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['type', 'errors'],
    disallowNullValues: const ['type', 'errors'],
  );
  return Error400Response(
    type: Error400Response._read_type(json['type']),
    errors: (json['errors'] as List<dynamic>)
        .map((e) => ErrorItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        Error400Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Error400Response._readExtras(
            Error400Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Error400ResponseToJson(Error400Response instance) =>
    <String, dynamic>{
      'type': ?Error400Response._write_type(instance.type),
      'errors': instance.errors.map((e) => e.toJson()).toList(),
    };
