// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['type', 'errors'],
    disallowNullValues: const ['type', 'errors'],
  );
  return ErrorResponse(
    type: ErrorResponse._read_type(json['type']),
    errors: (json['errors'] as List<dynamic>)
        .map((e) => ErrorItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        ErrorResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : ErrorResponse._readExtras(
            ErrorResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) =>
    <String, dynamic>{
      'type': ?ErrorResponse._write_type(instance.type),
      'errors': instance.errors.map((e) => e.toJson()).toList(),
    };
