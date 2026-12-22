// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServerErrorResponse _$ServerErrorResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['type', 'errors'],
    disallowNullValues: const ['type', 'errors'],
  );
  return ServerErrorResponse(
    type: ServerErrorResponse._read_type(json['type']),
    errors: (json['errors'] as List<dynamic>)
        .map((e) => ErrorItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        ServerErrorResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : ServerErrorResponse._readExtras(
            ServerErrorResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ServerErrorResponseToJson(
  ServerErrorResponse instance,
) => <String, dynamic>{
  'type': ?ServerErrorResponse._write_type(instance.type),
  'errors': instance.errors.map((e) => e.toJson()).toList(),
};
