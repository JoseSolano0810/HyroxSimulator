import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String formatearTiempo(int? milisegundos) {
  if (milisegundos == null) return 'TBD';
  int ms = milisegundos!;
  int horas = ms ~/ 3600000;
  int minutos = (ms % 3600000) ~/ 60000;
  int segundos = (ms % 60000) ~/ 1000;
  if (horas > 0) {
    return '${horas.toString().padLeft(2, '0')}:${minutos.toString().padLeft(2, '0')}:${segundos.toString().padLeft(2, '0')}';
  }
  return '${minutos.toString().padLeft(2, '0')}:${segundos.toString().padLeft(2, '0')}';
}
