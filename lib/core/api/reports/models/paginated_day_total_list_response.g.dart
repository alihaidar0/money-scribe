// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_day_total_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedDayTotalList$Response _$PaginatedDayTotalList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedDayTotalList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => DayTotal$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedDayTotalList$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedDayTotalList$Response._readExtras(
            PaginatedDayTotalList$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedDayTotalList$ResponseToJson(
  PaginatedDayTotalList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
