import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventosRegistroRecord extends FirestoreRecord {
  EventosRegistroRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "evento_ref" field.
  DocumentReference? _eventoRef;
  DocumentReference? get eventoRef => _eventoRef;
  bool hasEventoRef() => _eventoRef != null;

  // "usuario_ref" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "nombre_competidor" field.
  String? _nombreCompetidor;
  String get nombreCompetidor => _nombreCompetidor ?? '';
  bool hasNombreCompetidor() => _nombreCompetidor != null;

  // "categoria_ref" field.
  DocumentReference? _categoriaRef;
  DocumentReference? get categoriaRef => _categoriaRef;
  bool hasCategoriaRef() => _categoriaRef != null;

  // "rango_edad" field.
  String? _rangoEdad;
  String get rangoEdad => _rangoEdad ?? '';
  bool hasRangoEdad() => _rangoEdad != null;

  // "integrantes" field.
  List<DocumentReference>? _integrantes;
  List<DocumentReference> get integrantes => _integrantes ?? const [];
  bool hasIntegrantes() => _integrantes != null;

  void _initializeFields() {
    _eventoRef = snapshotData['evento_ref'] as DocumentReference?;
    _usuarioRef = snapshotData['usuario_ref'] as DocumentReference?;
    _nombreCompetidor = snapshotData['nombre_competidor'] as String?;
    _categoriaRef = snapshotData['categoria_ref'] as DocumentReference?;
    _rangoEdad = snapshotData['rango_edad'] as String?;
    _integrantes = getDataList(snapshotData['integrantes']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('eventos_registro');

  static Stream<EventosRegistroRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventosRegistroRecord.fromSnapshot(s));

  static Future<EventosRegistroRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventosRegistroRecord.fromSnapshot(s));

  static EventosRegistroRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EventosRegistroRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventosRegistroRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventosRegistroRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventosRegistroRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventosRegistroRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEventosRegistroRecordData({
  DocumentReference? eventoRef,
  DocumentReference? usuarioRef,
  String? nombreCompetidor,
  DocumentReference? categoriaRef,
  String? rangoEdad,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'evento_ref': eventoRef,
      'usuario_ref': usuarioRef,
      'nombre_competidor': nombreCompetidor,
      'categoria_ref': categoriaRef,
      'rango_edad': rangoEdad,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventosRegistroRecordDocumentEquality
    implements Equality<EventosRegistroRecord> {
  const EventosRegistroRecordDocumentEquality();

  @override
  bool equals(EventosRegistroRecord? e1, EventosRegistroRecord? e2) {
    const listEquality = ListEquality();
    return e1?.eventoRef == e2?.eventoRef &&
        e1?.usuarioRef == e2?.usuarioRef &&
        e1?.nombreCompetidor == e2?.nombreCompetidor &&
        e1?.categoriaRef == e2?.categoriaRef &&
        e1?.rangoEdad == e2?.rangoEdad &&
        listEquality.equals(e1?.integrantes, e2?.integrantes);
  }

  @override
  int hash(EventosRegistroRecord? e) => const ListEquality().hash([
        e?.eventoRef,
        e?.usuarioRef,
        e?.nombreCompetidor,
        e?.categoriaRef,
        e?.rangoEdad,
        const ListEquality().hash(e?.integrantes)
      ]);

  @override
  bool isValidKey(Object? o) => o is EventosRegistroRecord;
}
