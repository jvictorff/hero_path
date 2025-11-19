// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'hero_model.freezed.dart';
part 'hero_model.g.dart';


@freezed
abstract class Hero with _$Hero {
    factory Hero({
        @JsonKey(name: 'id') @Default(0) int id,
        @JsonKey(name: 'name') @Default('') String name,
        @JsonKey(name: 'slug') @Default('') String slug,
        @JsonKey(name: 'powerstats') @Default(Powerstats()) Powerstats powerstats,
        @JsonKey(name: 'appearance') @Default(Appearance()) Appearance appearance,
        @JsonKey(name: 'biography') @Default(Biography()) Biography biography,
        @JsonKey(name: 'work') @Default(Work()) Work work,
        @JsonKey(name: 'connections') @Default(Connections()) Connections connections,
        @JsonKey(name: 'images') @Default(HeroImages()) HeroImages images,
    }) = _Hero;

    factory Hero.fromJson(Map<String, dynamic> json) => _$HeroFromJson(json);
}


@freezed
abstract class Powerstats with _$Powerstats {
    const factory Powerstats({
        @JsonKey(name: 'intelligence') @Default(0) int intelligence,
        @JsonKey(name: 'strength') @Default(0) int strength,
        @JsonKey(name: 'speed') @Default(0) int speed,
        @JsonKey(name: 'durability') @Default(0) int durability,
        @JsonKey(name: 'power') @Default(0) int power,
        @JsonKey(name: 'combat') @Default(0) int combat,
    }) = _Powerstats;

    factory Powerstats.fromJson(Map<String, dynamic> json) => _$PowerstatsFromJson(json);
}


@freezed
abstract class Appearance with _$Appearance {
    const factory Appearance({
        @JsonKey(name: 'gender') @Default('') String gender,
        @JsonKey(name: 'race') @Default('') String race,
        @JsonKey(name: 'height') @Default([]) List<dynamic> height,
        @JsonKey(name: 'weight') @Default([]) List<dynamic> weight,
        @JsonKey(name: 'eyeColor') @Default('') String eyeColor,
        @JsonKey(name: 'hairColor') @Default('') String hairColor,
    }) = _Appearance;

    factory Appearance.fromJson(Map<String, dynamic> json) => _$AppearanceFromJson(json);
}


@freezed
abstract class Biography with _$Biography {
    const factory Biography({
        @JsonKey(name: 'fullName') @Default('') String fullName,
        @JsonKey(name: 'alterEgos') @Default('') String alterEgos,
        @JsonKey(name: 'aliases') @Default([]) List<dynamic> aliases,
        @JsonKey(name: 'placeOfBirth') @Default('') String placeOfBirth,
        @JsonKey(name: 'firstAppearance') @Default('') String firstAppearance,
        @JsonKey(name: 'publisher') @Default('') String publisher,
        @JsonKey(name: 'alignment') @Default('') String alignment,
    }) = _Biography;

    factory Biography.fromJson(Map<String, dynamic> json) => _$BiographyFromJson(json);
}


@freezed
abstract class Work with _$Work {
    const factory Work({
        @JsonKey(name: 'occupation') @Default('') String occupation,
        @JsonKey(name: 'base') @Default('') String base,
    }) = _Work;

    factory Work.fromJson(Map<String, dynamic> json) => _$WorkFromJson(json);
}


@freezed
abstract class Connections with _$Connections {
    const factory Connections({
        @JsonKey(name: 'groupAffiliation') @Default('') String groupAffiliation,
        @JsonKey(name: 'relatives') @Default('') String relatives,
    }) = _Connections;

    factory Connections.fromJson(Map<String, dynamic> json) => _$ConnectionsFromJson(json);
}


@freezed
abstract class HeroImages with _$HeroImages {
    const factory HeroImages({
        @JsonKey(name: 'xs') @Default('') String xs,
        @JsonKey(name: 'sm') @Default('') String sm,
        @JsonKey(name: 'md') @Default('') String md,
        @JsonKey(name: 'lg') @Default('') String lg,
    }) = _HeroImages;

    factory HeroImages.fromJson(Map<String, dynamic> json) => _$HeroImagesFromJson(json);
}
