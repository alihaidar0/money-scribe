// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_session_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSessionList$Response _$PaginatedSessionList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSessionList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Session$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSessionList$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedSessionList$Response._readExtras(
            PaginatedSessionList$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSessionList$ResponseToJson(
  PaginatedSessionList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
