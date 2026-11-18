import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoriaRecord extends FirestoreRecord {
  CategoriaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "modalidad" field.
  String? _modalidad;
  String get modalidad => _modalidad ?? '';
  bool hasModalidad() => _modalidad != null;

  // "rango_edad" field.
  String? _rangoEdad;
  String get rangoEdad => _rangoEdad ?? '';
  bool hasRangoEdad() => _rangoEdad != null;

  // "nombre_completo_categoria" field.
  String? _nombreCompletoCategoria;
  String get nombreCompletoCategoria => _nombreCompletoCategoria ?? '';
  bool hasNombreCompletoCategoria() => _nombreCompletoCategoria != null;

  void _initializeFields() {
    _modalidad = snapshotData['modalidad'] as String?;
    _rangoEdad = snapshotData['rango_edad'] as String?;
    _nombreCompletoCategoria =
        snapshotData['nombre_completo_categoria'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('categoria');

  static Stream<CategoriaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CategoriaRecord.fromSnapshot(s));

  static Future<CategoriaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CategoriaRecord.fromSnapshot(s));

  static CategoriaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CategoriaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CategoriaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CategoriaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CategoriaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CategoriaRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCategoriaRecordData({
  String? modalidad,
  String? rangoEdad,
  String? nombreCompletoCategoria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'modalidad': modalidad,
      'rango_edad': rangoEdad,
      'nombre_completo_categoria': nombreCompletoCategoria,
    }.withoutNulls,
  );

  return firestoreData;
}

class CategoriaRecordDocumentEquality implements Equality<CategoriaRecord> {
  const CategoriaRecordDocumentEquality();

  @override
  bool equals(CategoriaRecord? e1, CategoriaRecord? e2) {
    return e1?.modalidad == e2?.modalidad &&
        e1?.rangoEdad == e2?.rangoEdad &&
        e1?.nombreCompletoCategoria == e2?.nombreCompletoCategoria;
  }

  @override
  int hash(CategoriaRecord? e) => const ListEquality()
      .hash([e?.modalidad, e?.rangoEdad, e?.nombreCompletoCategoria]);

  @override
  bool isValidKey(Object? o) => o is CategoriaRecord;
}
