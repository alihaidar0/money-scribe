// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInRequest$Response _$SignInRequest$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['email', 'device'],
    disallowNullValues: const ['language', 'time_zone', 'email', 'device'],
  );
  return SignInRequest$Response(
    language: SignInRequest$Response._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    email: json['email'] as String,
    device: DeviceRequest.fromJson(json['device'] as Map<String, dynamic>),
    additionalProperties:
        SignInRequest$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : SignInRequest$Response._readExtras(
            SignInRequest$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SignInRequest$ResponseToJson(
  SignInRequest$Response instance,
) => <String, dynamic>{
  'language': ?SignInRequest$Response._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'email': instance.email,
  'device': instance.device.toJson(),
};
