// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_security_event_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSecurityEventList$Request _$PaginatedSecurityEventList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSecurityEventList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => SecurityEvent$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSecurityEventList$Request._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PaginatedSecurityEventList$Request._readExtras(
            PaginatedSecurityEventList$Request._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedSecurityEventList$RequestToJson(
  PaginatedSecurityEventList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
