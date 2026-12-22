// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_session_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSessionList$Request _$PaginatedSessionList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSessionList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Session$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSessionList$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedSessionList$Request._readExtras(
            PaginatedSessionList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSessionList$RequestToJson(
  PaginatedSessionList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
