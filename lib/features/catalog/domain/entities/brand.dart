import 'package:equatable/equatable.dart';

class Brand extends Equatable {
  const Brand({
    required this.id,
    required this.name,
    this.badgeInitial,
    this.isAll = false,
  });

  final String id;
  final String name;
  final String? badgeInitial;
  final bool isAll;

  @override
  List<Object?> get props => [id, name, badgeInitial, isAll];
}
