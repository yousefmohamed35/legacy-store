import 'package:equatable/equatable.dart';

class GenericDropdownMenuItem<T> extends Equatable {
  final String title;
  final String? image;
  final T? value;
  final String? description;
  final bool isEnabled;
  final int? id;
  final int? cost;

  const GenericDropdownMenuItem( {
    this.description,
    required this.title,
    this.value,
    this.id,
    this.image,
    this.isEnabled = true,
    this.cost,
  });

  @override
  List<Object?> get props => [title, image, id, value, isEnabled, cost, description];
}
