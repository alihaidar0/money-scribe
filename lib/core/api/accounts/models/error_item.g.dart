// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorItem _$ErrorItemFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['code', 'detail', 'attr'],
    disallowNullValues: const [
      'code',
      'detail',
      'attempts_left',
      'min_length',
      'max_length',
    ],
  );
  return ErrorItem(
    code: json['code'] as String,
    detail: json['detail'] as String,
    attr: json['attr'] as String?,
    attemptsLeft: ErrorItem._read_attemptsLeft(json['attempts_left']),
    minLength: ErrorItem._read_minLength(json['min_length']),
    maxLength: ErrorItem._read_maxLength(json['max_length']),
    remaining: !json.containsKey('remaining')
        ? null
        : ErrorItem._read_remaining(json['remaining']),
    additionalProperties:
        ErrorItem._extras(json, 'additionalProperties') == null
        ? const {}
        : ErrorItem._readExtras(
            ErrorItem._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ErrorItemToJson(ErrorItem instance) => <String, dynamic>{
  'code': instance.code,
  'detail': instance.detail,
  'attr': instance.attr,
  'attempts_left': ?ErrorItem._write_attemptsLeft(instance.attemptsLeft),
  'min_length': ?ErrorItem._write_minLength(instance.minLength),
  'max_length': ?ErrorItem._write_maxLength(instance.maxLength),
  if (instance.remaining case final $value?)
    'remaining': ErrorItem._write_remaining($value),
};
