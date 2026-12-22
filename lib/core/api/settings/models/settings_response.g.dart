// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Settings$Response _$Settings$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'language',
      'time_zone',
      'default_currency',
      'payment_mode',
      'first_pay_day',
      'second_pay_day',
      'remind_on_pay_days',
      'version',
      'updated_at',
    ],
    disallowNullValues: const [
      'language',
      'time_zone',
      'first_pay_day',
      'second_pay_day',
      'remind_on_pay_days',
      'version',
      'updated_at',
    ],
  );
  return Settings$Response(
    language: json['language'] as String,
    timeZone: json['time_zone'] as String,
    defaultCurrency: Settings$Response._read_defaultCurrency(
      json['default_currency'],
    ),
    paymentMode: Settings$Response._read_paymentMode(json['payment_mode']),
    firstPayDay: Settings$Response._read_firstPayDay(json['first_pay_day']),
    secondPayDay: Settings$Response._read_secondPayDay(json['second_pay_day']),
    remindOnPayDays: json['remind_on_pay_days'] as bool,
    version: Settings$Response._read_version(json['version']),
    updatedAt: Settings$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Settings$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Settings$Response._readExtras(
            Settings$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Settings$ResponseToJson(
  Settings$Response instance,
) => <String, dynamic>{
  'language': instance.language,
  'time_zone': instance.timeZone,
  'default_currency': Settings$Response._write_defaultCurrency(
    instance.defaultCurrency,
  ),
  'payment_mode': Settings$Response._write_paymentMode(instance.paymentMode),
  'first_pay_day': ?Settings$Response._write_firstPayDay(instance.firstPayDay),
  'second_pay_day': ?Settings$Response._write_secondPayDay(
    instance.secondPayDay,
  ),
  'remind_on_pay_days': instance.remindOnPayDays,
  'version': ?Settings$Response._write_version(instance.version),
  'updated_at': ?Settings$Response._write_updatedAt(instance.updatedAt),
};
