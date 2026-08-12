import 'package:appointment_app/core/helpers/extentions.dart';
import 'package:json_annotation/json_annotation.dart';
part 'error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final String? message;
  final int? code;
  @JsonKey(name: 'data')
  final Map<String,dynamic>? errors;

  ApiErrorModel({
    this.message, 
    this.code,
    this.errors
    });

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);
  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);


  String getAllErrorMessages(){
    if(errors.isEmptyOrNull()){
      return message??'unknown error occurred';
    }

    final errorsMessage =errors!.entries.map(
      (entry) {
        final value =entry.value;
        return '${value.join(',')}';
      },
    ).join('\n');
    return errorsMessage;
  }
}
