import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MenuItemRecord extends FirestoreRecord {
  MenuItemRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "modified_at" field.
  DateTime? _modifiedAt;
  DateTime? get modifiedAt => _modifiedAt;
  bool hasModifiedAt() => _modifiedAt != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  bool hasRating() => _rating != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "availability" field.
  bool? _availability;
  bool get availability => _availability ?? false;
  bool hasAvailability() => _availability != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "preptime" field.
  double? _preptime;
  double get preptime => _preptime ?? 0.0;
  bool hasPreptime() => _preptime != null;

  // "orderDate" field.
  DateTime? _orderDate;
  DateTime? get orderDate => _orderDate;
  bool hasOrderDate() => _orderDate != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  void _initializeFields() {
    _description = snapshotData['description'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _modifiedAt = snapshotData['modified_at'] as DateTime?;
    _rating = castToType<double>(snapshotData['rating']);
    _image = snapshotData['image'] as String?;
    _availability = snapshotData['availability'] as bool?;
    _category = snapshotData['category'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _preptime = castToType<double>(snapshotData['preptime']);
    _orderDate = snapshotData['orderDate'] as DateTime?;
    _name = snapshotData['name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('MenuItem');

  static Stream<MenuItemRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MenuItemRecord.fromSnapshot(s));

  static Future<MenuItemRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MenuItemRecord.fromSnapshot(s));

  static MenuItemRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MenuItemRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MenuItemRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MenuItemRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MenuItemRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MenuItemRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMenuItemRecordData({
  String? description,
  DateTime? createdAt,
  DateTime? modifiedAt,
  double? rating,
  String? image,
  bool? availability,
  String? category,
  double? price,
  double? preptime,
  DateTime? orderDate,
  String? name,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'description': description,
      'created_at': createdAt,
      'modified_at': modifiedAt,
      'rating': rating,
      'image': image,
      'availability': availability,
      'category': category,
      'price': price,
      'preptime': preptime,
      'orderDate': orderDate,
      'name': name,
    }.withoutNulls,
  );

  return firestoreData;
}

class MenuItemRecordDocumentEquality implements Equality<MenuItemRecord> {
  const MenuItemRecordDocumentEquality();

  @override
  bool equals(MenuItemRecord? e1, MenuItemRecord? e2) {
    return e1?.description == e2?.description &&
        e1?.createdAt == e2?.createdAt &&
        e1?.modifiedAt == e2?.modifiedAt &&
        e1?.rating == e2?.rating &&
        e1?.image == e2?.image &&
        e1?.availability == e2?.availability &&
        e1?.category == e2?.category &&
        e1?.price == e2?.price &&
        e1?.preptime == e2?.preptime &&
        e1?.orderDate == e2?.orderDate &&
        e1?.name == e2?.name;
  }

  @override
  int hash(MenuItemRecord? e) => const ListEquality().hash([
        e?.description,
        e?.createdAt,
        e?.modifiedAt,
        e?.rating,
        e?.image,
        e?.availability,
        e?.category,
        e?.price,
        e?.preptime,
        e?.orderDate,
        e?.name
      ]);

  @override
  bool isValidKey(Object? o) => o is MenuItemRecord;
}
