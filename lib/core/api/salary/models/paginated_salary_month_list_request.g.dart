// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_salary_month_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSalaryMonthList$Request _$PaginatedSalaryMonthList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSalaryMonthList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => SalaryMonth$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSalaryMonthList$Request._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PaginatedSalaryMonthList$Request._readExtras(
            PaginatedSalaryMonthList$Request._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedSalaryMonthList$RequestToJson(
  PaginatedSalaryMonthList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
