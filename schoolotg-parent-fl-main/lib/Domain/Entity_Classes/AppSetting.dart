import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class AppSetting extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String key;

  final String value;

  final String userPhone;

  const AppSetting(
      {this.id,
      required this.key,
      required this.value,
      required this.userPhone});

  factory AppSetting.fromJson(Map<String, dynamic> json, {int? localId}) {
    return AppSetting(
      id: localId,
      key: json["keyName"]?.toString() ?? "",
      value: json["value"]?.toString() ?? "",
      userPhone: json["userPhone"]?.toString() ?? "",
    );
  }

  @override
  List<Object?> get props => [key, value, userPhone];
}
