// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInRequest$Request _$SignInRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email', 'password', 'device'],
    disallowNullValues: const [
      'language',
      'time_zone',
      'email',
      'password',
      'captcha_token',
      'device',
    ],
  );
  return SignInRequest$Request(
    language: SignInRequest$Request._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    email: json['email'] as String,
    password: json['password'] as String,
    captchaToken: json['captcha_token'] as String?,
    device: DeviceRequest.fromJson(json['device'] as Map<String, dynamic>),
    additionalProperties:
        SignInRequest$Request._extras(json, 'additionalProperties') == null
        ? const {}
        : SignInRequest$Request._readExtras(
            SignInRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SignInRequest$RequestToJson(
  SignInRequest$Request instance,
) => <String, dynamic>{
  'language': ?SignInRequest$Request._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'email': instance.email,
  'password': instance.password,
  'captcha_token': ?instance.captchaToken,
  'device': instance.device.toJson(),
};
