import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrderItemsRecord extends FirestoreRecord {
  OrderItemsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "item" field.
  DocumentReference? _item;
  DocumentReference? get item => _item;
  bool hasItem() => _item != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "orderdare" field.
  DateTime? _orderdare;
  DateTime? get orderdare => _orderdare;
  bool hasOrderdare() => _orderdare != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _item = snapshotData['item'] as DocumentReference?;
    _quantity = castToType<int>(snapshotData['quantity']);
    _price = castToType<double>(snapshotData['price']);
    _name = snapshotData['name'] as String?;
    _image = snapshotData['image'] as String?;
    _orderdare = snapshotData['orderdare'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('OrderItems')
          : FirebaseFirestore.instance.collectionGroup('OrderItems');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('OrderItems').doc(id);

  static Stream<OrderItemsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrderItemsRecord.fromSnapshot(s));

  static Future<OrderItemsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrderItemsRecord.fromSnapshot(s));

  static OrderItemsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OrderItemsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrderItemsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrderItemsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrderItemsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrderItemsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrderItemsRecordData({
  DocumentReference? item,
  int? quantity,
  double? price,
  String? name,
  String? image,
  DateTime? orderdare,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'item': item,
      'quantity': quantity,
      'price': price,
      'name': name,
      'image': image,
      'orderdare': orderdare,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrderItemsRecordDocumentEquality implements Equality<OrderItemsRecord> {
  const OrderItemsRecordDocumentEquality();

  @override
  bool equals(OrderItemsRecord? e1, OrderItemsRecord? e2) {
    return e1?.item == e2?.item &&
        e1?.quantity == e2?.quantity &&
        e1?.price == e2?.price &&
        e1?.name == e2?.name &&
        e1?.image == e2?.image &&
        e1?.orderdare == e2?.orderdare;
  }

  @override
  int hash(OrderItemsRecord? e) => const ListEquality()
      .hash([e?.item, e?.quantity, e?.price, e?.name, e?.image, e?.orderdare]);

  @override
  bool isValidKey(Object? o) => o is OrderItemsRecord;
}
