// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_day_total_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedDayTotalList$Request _$PaginatedDayTotalList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedDayTotalList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => DayTotal$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedDayTotalList$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedDayTotalList$Request._readExtras(
            PaginatedDayTotalList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedDayTotalList$RequestToJson(
  PaginatedDayTotalList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
