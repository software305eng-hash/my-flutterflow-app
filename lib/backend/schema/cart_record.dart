import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartRecord extends FirestoreRecord {
  CartRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "addedTime" field.
  DateTime? _addedTime;
  DateTime? get addedTime => _addedTime;
  bool hasAddedTime() => _addedTime != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "item" field.
  List<DocumentReference>? _item;
  List<DocumentReference> get item => _item ?? const [];
  bool hasItem() => _item != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as DocumentReference?;
    _quantity = castToType<int>(snapshotData['quantity']);
    _name = snapshotData['name'] as String?;
    _addedTime = snapshotData['addedTime'] as DateTime?;
    _price = castToType<double>(snapshotData['price']);
    _image = snapshotData['image'] as String?;
    _item = getDataList(snapshotData['item']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Cart');

  static Stream<CartRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CartRecord.fromSnapshot(s));

  static Future<CartRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CartRecord.fromSnapshot(s));

  static CartRecord fromSnapshot(DocumentSnapshot snapshot) => CartRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CartRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CartRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CartRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CartRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCartRecordData({
  DocumentReference? userId,
  int? quantity,
  String? name,
  DateTime? addedTime,
  double? price,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'quantity': quantity,
      'name': name,
      'addedTime': addedTime,
      'price': price,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class CartRecordDocumentEquality implements Equality<CartRecord> {
  const CartRecordDocumentEquality();

  @override
  bool equals(CartRecord? e1, CartRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userId == e2?.userId &&
        e1?.quantity == e2?.quantity &&
        e1?.name == e2?.name &&
        e1?.addedTime == e2?.addedTime &&
        e1?.price == e2?.price &&
        e1?.image == e2?.image &&
        listEquality.equals(e1?.item, e2?.item);
  }

  @override
  int hash(CartRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.quantity,
        e?.name,
        e?.addedTime,
        e?.price,
        e?.image,
        e?.item
      ]);

  @override
  bool isValidKey(Object? o) => o is CartRecord;
}
