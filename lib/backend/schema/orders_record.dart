import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrdersRecord extends FirestoreRecord {
  OrdersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "orderId" field.
  String? _orderId;
  String get orderId => _orderId ?? '';
  bool hasOrderId() => _orderId != null;

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "totalPrice" field.
  double? _totalPrice;
  double get totalPrice => _totalPrice ?? 0.0;
  bool hasTotalPrice() => _totalPrice != null;

  // "orderType" field.
  String? _orderType;
  String get orderType => _orderType ?? '';
  bool hasOrderType() => _orderType != null;

  // "deliveryAddress" field.
  String? _deliveryAddress;
  String get deliveryAddress => _deliveryAddress ?? '';
  bool hasDeliveryAddress() => _deliveryAddress != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "orderDate" field.
  DateTime? _orderDate;
  DateTime? get orderDate => _orderDate;
  bool hasOrderDate() => _orderDate != null;

  // "estimatedTime" field.
  String? _estimatedTime;
  String get estimatedTime => _estimatedTime ?? '';
  bool hasEstimatedTime() => _estimatedTime != null;

  void _initializeFields() {
    _orderId = snapshotData['orderId'] as String?;
    _userId = snapshotData['userId'] as DocumentReference?;
    _totalPrice = castToType<double>(snapshotData['totalPrice']);
    _orderType = snapshotData['orderType'] as String?;
    _deliveryAddress = snapshotData['deliveryAddress'] as String?;
    _status = snapshotData['status'] as String?;
    _orderDate = snapshotData['orderDate'] as DateTime?;
    _estimatedTime = snapshotData['estimatedTime'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Orders');

  static Stream<OrdersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrdersRecord.fromSnapshot(s));

  static Future<OrdersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrdersRecord.fromSnapshot(s));

  static OrdersRecord fromSnapshot(DocumentSnapshot snapshot) => OrdersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrdersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrdersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrdersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrdersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrdersRecordData({
  String? orderId,
  DocumentReference? userId,
  double? totalPrice,
  String? orderType,
  String? deliveryAddress,
  String? status,
  DateTime? orderDate,
  String? estimatedTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'orderId': orderId,
      'userId': userId,
      'totalPrice': totalPrice,
      'orderType': orderType,
      'deliveryAddress': deliveryAddress,
      'status': status,
      'orderDate': orderDate,
      'estimatedTime': estimatedTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrdersRecordDocumentEquality implements Equality<OrdersRecord> {
  const OrdersRecordDocumentEquality();

  @override
  bool equals(OrdersRecord? e1, OrdersRecord? e2) {
    return e1?.orderId == e2?.orderId &&
        e1?.userId == e2?.userId &&
        e1?.totalPrice == e2?.totalPrice &&
        e1?.orderType == e2?.orderType &&
        e1?.deliveryAddress == e2?.deliveryAddress &&
        e1?.status == e2?.status &&
        e1?.orderDate == e2?.orderDate &&
        e1?.estimatedTime == e2?.estimatedTime;
  }

  @override
  int hash(OrdersRecord? e) => const ListEquality().hash([
        e?.orderId,
        e?.userId,
        e?.totalPrice,
        e?.orderType,
        e?.deliveryAddress,
        e?.status,
        e?.orderDate,
        e?.estimatedTime
      ]);

  @override
  bool isValidKey(Object? o) => o is OrdersRecord;
}
