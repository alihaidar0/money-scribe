// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyList$Response _$DeviceKeyList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return DeviceKeyList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => DeviceKey$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DeviceKeyList$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKeyList$Response._readExtras(
            DeviceKeyList$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyList$ResponseToJson(
  DeviceKeyList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
