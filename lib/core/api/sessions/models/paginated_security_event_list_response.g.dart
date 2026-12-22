// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_security_event_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSecurityEventList$Response
_$PaginatedSecurityEventList$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSecurityEventList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => SecurityEvent$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSecurityEventList$Response._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PaginatedSecurityEventList$Response._readExtras(
            PaginatedSecurityEventList$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedSecurityEventList$ResponseToJson(
  PaginatedSecurityEventList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
