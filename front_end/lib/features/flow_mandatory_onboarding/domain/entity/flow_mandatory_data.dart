import 'dart:io';
import 'package:equatable/equatable.dart';

class FlowMandatoryEntity extends Equatable {
  final String name;
  final String gender;
  final DateTime birthdate;
  final String bio;
  final File? avatar;
  final List<int> interests;
  final String country;
  final String city;
  final double long;
  final double lat;
  final String countryCode;

  FlowMandatoryEntity({
    this.countryCode = 'SY',
    this.country = '',
    this.city = '',
    this.long = 0.0,
    this.lat = 0.0,
    this.name = '',
    this.gender = '',
    DateTime? birthdate,
    this.bio = '',
    this.avatar,
    this.interests = const [],
  }) : birthdate = birthdate ?? DateTime(2000);

  FlowMandatoryEntity copyWith({
    String? name,
    String? gender,
    String? country,
    String? city,
    String? countryCode,
    double? long,
    double? lat,
    DateTime? birthdate,
    String? bio,
    File? avatar,
    List<int>? interests,
  }) {
    return FlowMandatoryEntity(
      city: city ?? this.city,
      country: city ?? this.city,
      countryCode: countryCode ?? this.countryCode,
      long: long ?? this.long,
      lat: lat ?? this.lat,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      birthdate: birthdate ?? this.birthdate,
      bio: bio ?? this.bio,
      avatar: avatar ?? this.avatar,
      interests: interests ?? this.interests,
    );
  }

  @override
  List<Object?> get props => [name, gender, birthdate, bio, avatar, interests];
}
