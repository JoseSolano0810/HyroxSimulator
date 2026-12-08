import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection pedido
class PedidoRecord extends FirestoreRecord {
  PedidoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuario_ref" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "producto_ref" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  bool hasProductoRef() => _productoRef != null;

  // "producto_nombre" field.
  String? _productoNombre;
  String get productoNombre => _productoNombre ?? '';
  bool hasProductoNombre() => _productoNombre != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "numero_pedido" field.
  String? _numeroPedido;
  String get numeroPedido => _numeroPedido ?? '';
  bool hasNumeroPedido() => _numeroPedido != null;

  // "usuario_nombre" field.
  String? _usuarioNombre;
  String get usuarioNombre => _usuarioNombre ?? '';
  bool hasUsuarioNombre() => _usuarioNombre != null;

  void _initializeFields() {
    _usuarioRef = snapshotData['usuario_ref'] as DocumentReference?;
    _productoRef = snapshotData['producto_ref'] as DocumentReference?;
    _productoNombre = snapshotData['producto_nombre'] as String?;
    _total = castToType<double>(snapshotData['total']);
    _fecha = snapshotData['fecha'] as DateTime?;
    _estado = snapshotData['estado'] as String?;
    _numeroPedido = snapshotData['numero_pedido'] as String?;
    _usuarioNombre = snapshotData['usuario_nombre'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedido');

  static Stream<PedidoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidoRecord.fromSnapshot(s));

  static Future<PedidoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidoRecord.fromSnapshot(s));

  static PedidoRecord fromSnapshot(DocumentSnapshot snapshot) => PedidoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidoRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidoRecordData({
  DocumentReference? usuarioRef,
  DocumentReference? productoRef,
  String? productoNombre,
  double? total,
  DateTime? fecha,
  String? estado,
  String? numeroPedido,
  String? usuarioNombre,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuario_ref': usuarioRef,
      'producto_ref': productoRef,
      'producto_nombre': productoNombre,
      'total': total,
      'fecha': fecha,
      'estado': estado,
      'numero_pedido': numeroPedido,
      'usuario_nombre': usuarioNombre,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidoRecordDocumentEquality implements Equality<PedidoRecord> {
  const PedidoRecordDocumentEquality();

  @override
  bool equals(PedidoRecord? e1, PedidoRecord? e2) {
    return e1?.usuarioRef == e2?.usuarioRef &&
        e1?.productoRef == e2?.productoRef &&
        e1?.productoNombre == e2?.productoNombre &&
        e1?.total == e2?.total &&
        e1?.fecha == e2?.fecha &&
        e1?.estado == e2?.estado &&
        e1?.numeroPedido == e2?.numeroPedido &&
        e1?.usuarioNombre == e2?.usuarioNombre;
  }

  @override
  int hash(PedidoRecord? e) => const ListEquality().hash([
        e?.usuarioRef,
        e?.productoRef,
        e?.productoNombre,
        e?.total,
        e?.fecha,
        e?.estado,
        e?.numeroPedido,
        e?.usuarioNombre
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidoRecord;
}
