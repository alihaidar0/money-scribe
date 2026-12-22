// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_key_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceKeyList$Request _$DeviceKeyList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return DeviceKeyList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => DeviceKey$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DeviceKeyList$Request._extras(json, 'additionalProperties') == null
        ? const {}
        : DeviceKeyList$Request._readExtras(
            DeviceKeyList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DeviceKeyList$RequestToJson(
  DeviceKeyList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
