// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_request_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportRequestRequest$Response _$ExportRequestRequest$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['kinds'],
    disallowNullValues: const ['kinds', 'from', 'to'],
  );
  return ExportRequestRequest$Response(
    kinds: ExportRequestRequest$Response._read_kinds(json['kinds']),
    from: json['from'] as String?,
    to: json['to'] as String?,
    additionalProperties:
        ExportRequestRequest$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : ExportRequestRequest$Response._readExtras(
            ExportRequestRequest$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ExportRequestRequest$ResponseToJson(
  ExportRequestRequest$Response instance,
) => <String, dynamic>{
  'kinds': ?ExportRequestRequest$Response._write_kinds(instance.kinds),
  'from': ?instance.from,
  'to': ?instance.to,
};
