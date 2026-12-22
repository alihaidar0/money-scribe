// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSummary$Response _$UserSummary$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'email'],
    disallowNullValues: const ['id', 'name', 'email'],
  );
  return UserSummary$Response(
    id: json['id'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    additionalProperties:
        UserSummary$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : UserSummary$Response._readExtras(
            UserSummary$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$UserSummary$ResponseToJson(
  UserSummary$Response instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
};
