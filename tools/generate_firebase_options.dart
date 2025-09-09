import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('android/app/google-services.json');
  if (!file.existsSync()) {
    print('❌ google-services.json not found at android/app/');
    exit(1);
  }

  final json = jsonDecode(file.readAsStringSync());

  final projectId = json['project_info']['project_id'];
  final apiKey = json['client'][0]['api_key'][0]['current_key'];
  final appId = json['client'][0]['client_info']['mobilesdk_app_id'];
  final messagingSenderId = json['project_info']['project_number'];
  final storageBucket = json['project_info']['storage_bucket'];

  print('''
import 'package:firebase_core/firebase_core.dart';

const FirebaseOptions firebaseOptions = FirebaseOptions(
  apiKey: "$apiKey",
  appId: "$appId",
  messagingSenderId: "$messagingSenderId",
  projectId: "$projectId",
  storageBucket: "$storageBucket",
);
''');
}
