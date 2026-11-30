import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  const CategoryEntity({
    required this.name,
    required this.slug,
    required this.url,
  });

  final String name;
  final String slug;
  final String url;

  @override
  List<Object?> get props => [name, slug, url];
}
