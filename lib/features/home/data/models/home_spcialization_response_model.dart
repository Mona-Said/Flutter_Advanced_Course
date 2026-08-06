import 'package:json_annotation/json_annotation.dart';
part 'home_spcialization_response_model.g.dart';
@JsonSerializable()
class HomeSpecializationModel {
  String? message;
  List<Data>? data;
  bool? status;
  int? code;

  HomeSpecializationModel({this.message, this.data, this.status, this.code});

 factory HomeSpecializationModel.fromJson(Map<String, dynamic> json) =>_$HomeSpecializationModelFromJson(json);


}

@JsonSerializable()
class Data {
  int? id;
  String? name;
  List<Doctors>? doctors;

  Data({this.id, this.name, this.doctors});

 factory Data.fromJson(Map<String, dynamic> json) =>_$DataFromJson(json);


}

@JsonSerializable()
class Doctors {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? photo;
  String? gender;
  String? address;
  String? description;
  String? degree;
  Specialization? specialization;
  int? appointPrice;
  String? startTime;
  String? endTime;

  Doctors(
      {this.id,
      this.name,
      this.email,
      this.phone,
      this.photo,
      this.gender,
      this.address,
      this.description,
      this.degree,
      this.specialization,
      this.appointPrice,
      this.startTime,
      this.endTime});

  factory Doctors.fromJson(Map<String, dynamic> json) =>_$DoctorsFromJson(json);


}

@JsonSerializable()
class Specialization {
  int? id;
  String? name;

  Specialization({this.id, this.name});

  factory Specialization.fromJson(Map<String, dynamic> json)=>_$SpecializationFromJson(json);


}


