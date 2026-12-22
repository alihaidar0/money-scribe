// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequest$Response _$RegisterRequest$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'email'],
    disallowNullValues: const ['language', 'time_zone', 'name', 'email'],
  );
  return RegisterRequest$Response(
    language: RegisterRequest$Response._read_language(json['language']),
    timeZone: json['time_zone'] as String?,
    name: json['name'] as String,
    email: json['email'] as String,
    additionalProperties:
        RegisterRequest$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : RegisterRequest$Response._readExtras(
            RegisterRequest$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RegisterRequest$ResponseToJson(
  RegisterRequest$Response instance,
) => <String, dynamic>{
  'language': ?RegisterRequest$Response._write_language(instance.language),
  'time_zone': ?instance.timeZone,
  'name': instance.name,
  'email': instance.email,
};
