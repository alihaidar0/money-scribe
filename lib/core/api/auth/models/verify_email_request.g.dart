// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyEmailRequest _$VerifyEmailRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['email', 'code', 'device'],
    disallowNullValues: const [
      'language',
      'time_zone',
      'email',
      'code',
      'device',
    ],
  );
  return VerifyEmailRequest(
    language: VerifyEmailRequest._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    email: json['email'] as String,
    code: json['code'] as String,
    device: DeviceRequest.fromJson(json['device'] as Map<String, dynamic>),
    additionalProperties:
        VerifyEmailRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : VerifyEmailRequest._readExtras(
            VerifyEmailRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$VerifyEmailRequestToJson(VerifyEmailRequest instance) =>
    <String, dynamic>{
      'language': ?VerifyEmailRequest._write_language(instance.language),
      'time_zone': ?instance.timeZone,
      'email': instance.email,
      'code': instance.code,
      'device': instance.device.toJson(),
    };
