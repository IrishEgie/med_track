import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

List<String>? convertDoubleToString(List<double> doubleForConversion) {
  // convert the double to a string
  return doubleForConversion
      .map((doubleValue) => doubleValue.toString())
      .toList();
}

double? convertStringToDouble(String stringForConversion) {
  // Convert a single string to a double
  return double.tryParse(stringForConversion);
}
