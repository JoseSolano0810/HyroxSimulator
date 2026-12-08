import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReglamentosRecord extends FirestoreRecord {
  ReglamentosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "orden" field.
  String? _orden;
  String get orden => _orden ?? '';
  bool hasOrden() => _orden != null;

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  void _initializeFields() {
    _orden = snapshotData['orden'] as String?;
    _titulo = snapshotData['titulo'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reglamentos');

  static Stream<ReglamentosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReglamentosRecord.fromSnapshot(s));

  static Future<ReglamentosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReglamentosRecord.fromSnapshot(s));

  static ReglamentosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReglamentosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReglamentosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReglamentosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReglamentosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReglamentosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createReglamentosRecordData({
  String? orden,
  String? titulo,
  String? descripcion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'orden': orden,
      'titulo': titulo,
      'descripcion': descripcion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReglamentosRecordDocumentEquality implements Equality<ReglamentosRecord> {
  const ReglamentosRecordDocumentEquality();

  @override
  bool equals(ReglamentosRecord? e1, ReglamentosRecord? e2) {
    return e1?.orden == e2?.orden &&
        e1?.titulo == e2?.titulo &&
        e1?.descripcion == e2?.descripcion;
  }

  @override
  int hash(ReglamentosRecord? e) =>
      const ListEquality().hash([e?.orden, e?.titulo, e?.descripcion]);

  @override
  bool isValidKey(Object? o) => o is ReglamentosRecord;
}
