// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_settings_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedSettingsUpdateRequest _$PatchedSettingsUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const [
      'language',
      'time_zone',
      'default_currency',
      'payment_mode',
      'remind_on_pay_days',
    ],
  );
  return PatchedSettingsUpdateRequest(
    language: PatchedSettingsUpdateRequest._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    defaultCurrency: PatchedSettingsUpdateRequest._read_defaultCurrency(
      json['default_currency'],
    ),
    paymentMode: PatchedSettingsUpdateRequest._read_paymentMode(
      json['payment_mode'],
    ),
    firstPayDay: PatchedSettingsUpdateRequest._read_firstPayDay(
      json['first_pay_day'],
    ),
    secondPayDay: PatchedSettingsUpdateRequest._read_secondPayDay(
      json['second_pay_day'],
    ),
    remindOnPayDays: json['remind_on_pay_days'] as bool?,
    additionalProperties:
        PatchedSettingsUpdateRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedSettingsUpdateRequest._readExtras(
            PatchedSettingsUpdateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedSettingsUpdateRequestToJson(
  PatchedSettingsUpdateRequest instance,
) => <String, dynamic>{
  'language': ?PatchedSettingsUpdateRequest._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'default_currency': ?PatchedSettingsUpdateRequest._write_defaultCurrency(
    instance.defaultCurrency,
  ),
  'payment_mode': ?PatchedSettingsUpdateRequest._write_paymentMode(
    instance.paymentMode,
  ),
  'first_pay_day': ?PatchedSettingsUpdateRequest._write_firstPayDay(
    instance.firstPayDay,
  ),
  'second_pay_day': ?PatchedSettingsUpdateRequest._write_secondPayDay(
    instance.secondPayDay,
  ),
  'remind_on_pay_days': ?instance.remindOnPayDays,
};
