// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_request_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportRequestRequest$Request _$ExportRequestRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['kinds', 'current_password'],
    disallowNullValues: const ['kinds', 'current_password', 'from', 'to'],
  );
  return ExportRequestRequest$Request(
    kinds: ExportRequestRequest$Request._read_kinds(json['kinds']),
    currentPassword: json['current_password'] as String,
    from: json['from'] as String?,
    to: json['to'] as String?,
    additionalProperties:
        ExportRequestRequest$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : ExportRequestRequest$Request._readExtras(
            ExportRequestRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ExportRequestRequest$RequestToJson(
  ExportRequestRequest$Request instance,
) => <String, dynamic>{
  'kinds': ?ExportRequestRequest$Request._write_kinds(instance.kinds),
  'current_password': instance.currentPassword,
  'from': ?instance.from,
  'to': ?instance.to,
};
