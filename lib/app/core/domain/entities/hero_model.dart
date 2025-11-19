// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'hero_model.freezed.dart';
part 'hero_model.g.dart';

Hero heroFromJson(String str) => Hero.fromJson(json.decode(str));

String heroToJson(Hero data) => json.encode(data.toJson());

@freezed
abstract class Hero with _$Hero {
    const factory Hero({
        required String id,
        required String name,
        required Powerstats powerstats,
        required Biography biography,
        required Appearance appearance,
        required Work work,
        required Connections connections,
        required HeroImage heroImage,
    }) = _Hero;

    factory Hero.fromJson(Map<String, dynamic> json) => _$HeroFromJson(json);
}

@freezed
abstract class Appearance with _$Appearance {
    const factory Appearance({
        required String gender,
        required String race,
        required List<String> height,
        required List<String> weight,
        @JsonKey(name: "eye-color")
        required String eyeColor,
        @JsonKey(name: "hair-color")
        required String hairColor,
    }) = _Appearance;

    factory Appearance.fromJson(Map<String, dynamic> json) => _$AppearanceFromJson(json);
}

@freezed
abstract class Biography with _$Biography {
    const factory Biography({
        @JsonKey(name: "full-name")
        required String fullName,
        @JsonKey(name: "alter-egos")
        required String alterEgos,
        required List<String> aliases,
        @JsonKey(name: "place-of-birth")
        required String placeOfBirth,
        @JsonKey(name: "first-appearance")
        required String firstAppearance,
        required String publisher,
        required String alignment,
    }) = _Biography;

    factory Biography.fromJson(Map<String, dynamic> json) => _$BiographyFromJson(json);
}

@freezed
abstract class Connections with _$Connections {
    const factory Connections({
        @JsonKey(name: "group-affiliation")
        required String groupAffiliation,
        required String relatives,
    }) = _Connections;

    factory Connections.fromJson(Map<String, dynamic> json) => _$ConnectionsFromJson(json);
}

@freezed
abstract class HeroImage with _$HeroImage {
    const factory HeroImage({
        required String url,
    }) = _HeroImage;

    factory HeroImage.fromJson(Map<String, dynamic> json) => _$HeroImageFromJson(json);
}

@freezed
abstract class Powerstats with _$Powerstats {
    const factory Powerstats({
        required String intelligence,
        required String strength,
        required String speed,
        required String durability,
        required String power,
        required String combat,
    }) = _Powerstats;

    factory Powerstats.fromJson(Map<String, dynamic> json) => _$PowerstatsFromJson(json);
}

@freezed
abstract class Work with _$Work {
    const factory Work({
        required String occupation,
        required String base,
    }) = _Work;

    factory Work.fromJson(Map<String, dynamic> json) => _$WorkFromJson(json);
}
