import 'package:equatable/equatable.dart';

class DimensionsEntity extends Equatable {
  const DimensionsEntity({
    required this.width,
    required this.height,
    required this.depth,
  });

  final double width;
  final double height;
  final double depth;

  @override
  List<Object?> get props => [width, height, depth];
}
