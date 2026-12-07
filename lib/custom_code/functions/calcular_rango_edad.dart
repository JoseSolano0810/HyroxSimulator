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

String calcularRangoEdad(
  DateTime? nacimiento,
  DateTime? fechaEvento,
) {
  if (nacimiento == null || fechaEvento == null) return '';

  var edad = fechaEvento!.year - nacimiento!.year;
  final aunNoCumple = fechaEvento!.month < nacimiento!.month ||
      (fechaEvento!.month == nacimiento!.month &&
          fechaEvento!.day < nacimiento!.day);
  if (aunNoCumple) edad--;

  if (edad < 16) return 'Menor de 16 años';
  if (edad <= 24) return '16-24';
  if (edad <= 29) return '25-29';
  if (edad <= 34) return '30-34';
  if (edad <= 39) return '35-39';
  if (edad <= 44) return '40-44';
  if (edad <= 49) return '45-49';
  if (edad <= 54) return '50-54';
  if (edad <= 59) return '55-59';
  if (edad <= 64) return '60-64';
  if (edad <= 69) return '65-69';
  if (edad <= 74) return '70-74';
  if (edad <= 79) return '75-79';
  if (edad <= 84) return '80-84';
  if (edad <= 89) return '85-89';
  return '90+';
}
