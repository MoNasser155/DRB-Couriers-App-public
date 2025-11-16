import 'package:freezed_annotation/freezed_annotation.dart';

part 'payout_model.freezed.dart';
part 'payout_model.g.dart';

@freezed
class PayoutModel with _$PayoutModel {
  const factory PayoutModel({
    required DateTime date,
    required double amount,
    required String currency,
  }) = _PayoutModel;

  factory PayoutModel.fromJson(Map<String, dynamic> json) =>
      _$PayoutModelFromJson(json);
}
