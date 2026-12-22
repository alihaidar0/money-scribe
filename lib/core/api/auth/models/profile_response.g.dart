// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Profile$Response _$Profile$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'email', 'language', 'time_zone'],
    disallowNullValues: const ['id', 'name', 'email', 'time_zone'],
  );
  return Profile$Response(
    id: json['id'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    language: Profile$Response._read_language(json['language']),
    timeZone: json['time_zone'] as String,
    additionalProperties:
        Profile$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Profile$Response._readExtras(
            Profile$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Profile$ResponseToJson(Profile$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'language': Profile$Response._write_language(instance.language),
      'time_zone': instance.timeZone,
    };
