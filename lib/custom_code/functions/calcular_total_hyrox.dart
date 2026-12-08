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

int calcularTotalHyrox(
  int run1min,
  int run1seg,
  int skimin,
  int skiSeg,
  int run2Min,
  int run2Seg,
  int pushMin,
  int pushSeg,
  int run3Min,
  int run3Seg,
  int pullMin,
  int pullSeg,
  int run4Min,
  int run4Seg,
  int burpeeMin,
  int burpeeSeg,
  int run5Min,
  int run5Seg,
  int rowMin,
  int rowSeg,
  int run6Min,
  int run6Seg,
  int farmerMin,
  int farmerSeg,
  int run7Min,
  int run7Seg,
  int lungesMin,
  int lungesSeg,
  int run8Min,
  int run8Seg,
  int wallMin,
  int wallSeg,
  int penaltyMin,
  int penaltySeg,
) {
  int toMs(int min, int seg) => (min * 60000) + (seg * 1000);

  return toMs(run1min, run1seg) +
      toMs(skimin, skiSeg) +
      toMs(run2Min, run2Seg) +
      toMs(pushMin, pushSeg) +
      toMs(run3Min, run3Seg) +
      toMs(pullMin, pullSeg) +
      toMs(run4Min, run4Seg) +
      toMs(burpeeMin, burpeeSeg) +
      toMs(run5Min, run5Seg) +
      toMs(rowMin, rowSeg) +
      toMs(run6Min, run6Seg) +
      toMs(farmerMin, farmerSeg) +
      toMs(run7Min, run7Seg) +
      toMs(lungesMin, lungesSeg) +
      toMs(run8Min, run8Seg) +
      toMs(wallMin, wallSeg) +
      toMs(penaltyMin, penaltySeg);
}
