import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import '../objectbox.g.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:path/path.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'dart:typed_data';
import 'package:flutter/services.dart';



class AppConstants {
  static String test_version = "";
  static String app_version = "1.0.0";
  
  AppConstants._();


  static Future<void> initialize() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();

      // Automatically gets the ID defined in your build.gradle/versions.properties
      test_version = packageInfo.packageName; 
      app_version = packageInfo.version;

      debugPrint("✅ AppConstants initialized: $test_version, $app_version");
    } catch (e) {
      debugPrint("⚠️ Failed to load package info: $e");
    }
  }


}


void addToPrefs(String key, String value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

Future<String> getDatafromPrefs(String key,) async {
  final prefs = await SharedPreferences.getInstance();
   return prefs.getString(key) ?? '';
}

String formatDate(DateTime date) {
  return "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year} ${date.hour.toString().padLeft(2, '0')}/${date.minute.toString().padLeft(2, '0')}/${date.second.toString().padLeft(2, '0')}";
}

String formatDateAM_PM(DateTime date) {
  return DateFormat('dd MMM yyyy – hh:mm a').format(date);
}

void print_log(String massage){
  debugPrint("$massage");
}

void print_log_red(String massage){
    debugPrint('\x1B[31m $massage \x1B[0m');
}

void screen_massage(BuildContext context,String massage){
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Error: $massage.")),
  );
}

// Uint8List _encode(String text, {bool isKanji = false}) {
//     // replace some non-ascii characters
//     text = text
//         .replaceAll("’", "'")
//         .replaceAll("´", "'")
//         .replaceAll("»", '"')
//         .replaceAll(" ", ' ')
//         .replaceAll("•", '.');

//     if (!isKanji) {
//       // Standard English/Latin
//       return codec.encode(text);
//     } else {
//       // It is a "Wide" character (> 255).
//       // Check if it is Marathi (Devanagari)
//       if (_isMarathi(text)) {
//         // TRY UTF-8 (Most modern printers might accept this)
//         return Uint8List.fromList(utf8.encode(text));
//       } 
      
//     }
//   }

//   bool _isMarathi(String text) {
//     if (text.isEmpty) return false;
//     int code = text.codeUnitAt(0);
//     // Devanagari unicode range is 0x0900 to 0x097F
//     return code >= 0x0900 && code <= 0x097F;
//   }