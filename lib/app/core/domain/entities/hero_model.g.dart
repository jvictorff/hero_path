// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hero_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Hero _$HeroFromJson(Map<String, dynamic> json) => _Hero(
  id: json['id'] as String,
  name: json['name'] as String,
  powerstats: Powerstats.fromJson(json['powerstats'] as Map<String, dynamic>),
  biography: Biography.fromJson(json['biography'] as Map<String, dynamic>),
  appearance: Appearance.fromJson(json['appearance'] as Map<String, dynamic>),
  work: Work.fromJson(json['work'] as Map<String, dynamic>),
  connections: Connections.fromJson(
    json['connections'] as Map<String, dynamic>,
  ),
  heroImage: HeroImage.fromJson(json['heroImage'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HeroToJson(_Hero instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'powerstats': instance.powerstats,
  'biography': instance.biography,
  'appearance': instance.appearance,
  'work': instance.work,
  'connections': instance.connections,
  'heroImage': instance.heroImage,
};

_Appearance _$AppearanceFromJson(Map<String, dynamic> json) => _Appearance(
  gender: json['gender'] as String,
  race: json['race'] as String,
  height: (json['height'] as List<dynamic>).map((e) => e as String).toList(),
  weight: (json['weight'] as List<dynamic>).map((e) => e as String).toList(),
  eyeColor: json['eye-color'] as String,
  hairColor: json['hair-color'] as String,
);

Map<String, dynamic> _$AppearanceToJson(_Appearance instance) =>
    <String, dynamic>{
      'gender': instance.gender,
      'race': instance.race,
      'height': instance.height,
      'weight': instance.weight,
      'eye-color': instance.eyeColor,
      'hair-color': instance.hairColor,
    };

_Biography _$BiographyFromJson(Map<String, dynamic> json) => _Biography(
  fullName: json['full-name'] as String,
  alterEgos: json['alter-egos'] as String,
  aliases: (json['aliases'] as List<dynamic>).map((e) => e as String).toList(),
  placeOfBirth: json['place-of-birth'] as String,
  firstAppearance: json['first-appearance'] as String,
  publisher: json['publisher'] as String,
  alignment: json['alignment'] as String,
);

Map<String, dynamic> _$BiographyToJson(_Biography instance) =>
    <String, dynamic>{
      'full-name': instance.fullName,
      'alter-egos': instance.alterEgos,
      'aliases': instance.aliases,
      'place-of-birth': instance.placeOfBirth,
      'first-appearance': instance.firstAppearance,
      'publisher': instance.publisher,
      'alignment': instance.alignment,
    };

_Connections _$ConnectionsFromJson(Map<String, dynamic> json) => _Connections(
  groupAffiliation: json['group-affiliation'] as String,
  relatives: json['relatives'] as String,
);

Map<String, dynamic> _$ConnectionsToJson(_Connections instance) =>
    <String, dynamic>{
      'group-affiliation': instance.groupAffiliation,
      'relatives': instance.relatives,
    };

_HeroImage _$HeroImageFromJson(Map<String, dynamic> json) =>
    _HeroImage(url: json['url'] as String);

Map<String, dynamic> _$HeroImageToJson(_HeroImage instance) =>
    <String, dynamic>{'url': instance.url};

_Powerstats _$PowerstatsFromJson(Map<String, dynamic> json) => _Powerstats(
  intelligence: json['intelligence'] as String,
  strength: json['strength'] as String,
  speed: json['speed'] as String,
  durability: json['durability'] as String,
  power: json['power'] as String,
  combat: json['combat'] as String,
);

Map<String, dynamic> _$PowerstatsToJson(_Powerstats instance) =>
    <String, dynamic>{
      'intelligence': instance.intelligence,
      'strength': instance.strength,
      'speed': instance.speed,
      'durability': instance.durability,
      'power': instance.power,
      'combat': instance.combat,
    };

_Work _$WorkFromJson(Map<String, dynamic> json) => _Work(
  occupation: json['occupation'] as String,
  base: json['base'] as String,
);

Map<String, dynamic> _$WorkToJson(_Work instance) => <String, dynamic>{
  'occupation': instance.occupation,
  'base': instance.base,
};
