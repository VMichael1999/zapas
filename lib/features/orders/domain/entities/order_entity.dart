import 'package:equatable/equatable.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';

enum OrderStage {
  confirmed(0),
  packed(1),
  onTheWay(2),
  delivered(3);

  const OrderStage(this.stepIndex);
  final int stepIndex;
}

class OrderLine extends Equatable {
  const OrderLine({
    required this.productId,
    required this.productName,
    required this.colorway,
    required this.size,
    required this.quantity,
    required this.unitPrice,
  });

  final String productId;
  final String productName;
  final Colorway colorway;
  final int size;
  final int quantity;
  final double unitPrice;

  double get lineTotal => unitPrice * quantity;

  @override
  List<Object?> get props => [
        productId,
        productName,
        colorway,
        size,
        quantity,
        unitPrice,
      ];
}

class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.lines,
    required this.total,
    required this.stage,
    required this.addressDetail,
    required this.shippingMethodName,
    required this.dateLabel,
  });

  final String id;
  final List<OrderLine> lines;
  final double total;
  final OrderStage stage;
  final String addressDetail;
  final String shippingMethodName;
  final String dateLabel;

  int get totalPairs => lines.fold<int>(0, (acc, line) => acc + line.quantity);

  String get district {
    final parts = addressDetail.split(' · ');
    return parts.length > 1 ? parts.last : addressDetail;
  }

  bool get isDelivered => stage == OrderStage.delivered;

  OrderEntity copyWith({OrderStage? stage}) {
    return OrderEntity(
      id: id,
      lines: lines,
      total: total,
      stage: stage ?? this.stage,
      addressDetail: addressDetail,
      shippingMethodName: shippingMethodName,
      dateLabel: dateLabel,
    );
  }

  @override
  List<Object?> get props => [
        id,
        lines,
        total,
        stage,
        addressDetail,
        shippingMethodName,
        dateLabel,
      ];
}
