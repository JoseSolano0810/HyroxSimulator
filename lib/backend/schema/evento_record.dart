import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventoRecord extends FirestoreRecord {
  EventoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "lugar" field.
  String? _lugar;
  String get lugar => _lugar ?? '';
  bool hasLugar() => _lugar != null;

  // "dia_evento" field.
  DateTime? _diaEvento;
  DateTime? get diaEvento => _diaEvento;
  bool hasDiaEvento() => _diaEvento != null;

  // "horario" field.
  DateTime? _horario;
  DateTime? get horario => _horario;
  bool hasHorario() => _horario != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  void _initializeFields() {
    _lugar = snapshotData['lugar'] as String?;
    _diaEvento = snapshotData['dia_evento'] as DateTime?;
    _horario = snapshotData['horario'] as DateTime?;
    _descripcion = snapshotData['descripcion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('evento');

  static Stream<EventoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventoRecord.fromSnapshot(s));

  static Future<EventoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventoRecord.fromSnapshot(s));

  static EventoRecord fromSnapshot(DocumentSnapshot snapshot) => EventoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventoRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEventoRecordData({
  String? lugar,
  DateTime? diaEvento,
  DateTime? horario,
  String? descripcion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'lugar': lugar,
      'dia_evento': diaEvento,
      'horario': horario,
      'descripcion': descripcion,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventoRecordDocumentEquality implements Equality<EventoRecord> {
  const EventoRecordDocumentEquality();

  @override
  bool equals(EventoRecord? e1, EventoRecord? e2) {
    return e1?.lugar == e2?.lugar &&
        e1?.diaEvento == e2?.diaEvento &&
        e1?.horario == e2?.horario &&
        e1?.descripcion == e2?.descripcion;
  }

  @override
  int hash(EventoRecord? e) => const ListEquality()
      .hash([e?.lugar, e?.diaEvento, e?.horario, e?.descripcion]);

  @override
  bool isValidKey(Object? o) => o is EventoRecord;
}
