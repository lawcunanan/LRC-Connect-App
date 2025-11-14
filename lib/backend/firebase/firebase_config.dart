import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCTMIED_SR0QdEXZJDMn3cX1Bi9yxxg2hI",
            authDomain: "btechlrc-ux3129.firebaseapp.com",
            projectId: "btechlrc-ux3129",
            storageBucket: "btechlrc-ux3129.firebasestorage.app",
            messagingSenderId: "152306998306",
            appId: "1:152306998306:web:b2f6c59568a8ffe17b3e7b"));
  } else {
    await Firebase.initializeApp();
  }
}
