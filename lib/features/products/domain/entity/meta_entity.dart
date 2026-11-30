import 'package:equatable/equatable.dart';

class MetaEntity extends Equatable {
  const MetaEntity({this.createdAt, this.updatedAt, this.barcode, this.qrCode});

  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? barcode;
  final String? qrCode;

  @override
  List<Object?> get props => [createdAt, updatedAt, barcode, qrCode];
}
