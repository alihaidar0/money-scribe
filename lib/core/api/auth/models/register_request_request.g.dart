// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequest$Request _$RegisterRequest$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'email', 'password'],
    disallowNullValues: const [
      'language',
      'time_zone',
      'name',
      'email',
      'password',
    ],
  );
  return RegisterRequest$Request(
    language: RegisterRequest$Request._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    name: json['name'] as String,
    email: json['email'] as String,
    password: json['password'] as String,
    additionalProperties:
        RegisterRequest$Request._extras(json, 'additionalProperties') == null
        ? const {}
        : RegisterRequest$Request._readExtras(
            RegisterRequest$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RegisterRequest$RequestToJson(
  RegisterRequest$Request instance,
) => <String, dynamic>{
  'language': ?RegisterRequest$Request._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'name': instance.name,
  'email': instance.email,
  'password': instance.password,
};
