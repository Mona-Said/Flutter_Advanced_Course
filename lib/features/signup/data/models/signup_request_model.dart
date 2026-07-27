import 'package:freezed_annotation/freezed_annotation.dart';
part 'signup_request_model.g.dart';

@JsonSerializable()
class SignUpRequestModel {
  final String email;
  final String name;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirm;
  final String phone;
  final int gender;

  SignUpRequestModel({
    required this.email,
    required this.name,
    required this.password,
    required this.passwordConfirm,
    required this.phone,
    required this.gender,
  });

  Map<String, dynamic> toJson() => _$SignUpRequestModelToJson(this);
}
