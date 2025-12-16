import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../routes/app_pages.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final Rxn<User> firebaseUser = Rxn<User>();
  final RxString role = 'student'.obs; // default
  bool authentication=false;
  User? get user => firebaseUser.value;

  String get userRole => role.value;

  @override
  void onInit() {
    firebaseUser.bindStream(_auth.authStateChanges());
    ever(firebaseUser, _handleAuthChanged);
    super.onInit();
  }

  void _handleAuthChanged(User? u) async {
    if (u == null) {
      role.value = 'student';
    } else {
      final doc = await _db.collection('users').doc(u.uid).get();
      if (doc.exists) {
        final data = doc.data();
        role.value = data?['role'] ?? 'student';
        if(authentication){
          if(role.value=="student"){
            Get.offNamed(Routes.STUDENT_DASHBOARD);
          }else{
            Get.offNamed(Routes.ADMIN_DASHBOARD);
          }
        }
      } else {
        // create user doc
        await _db.collection('users').doc(u.uid).set({
          'email': u.email,
          'displayName': u.displayName,
          'role': 'student',
          'photoURL': u.photoURL,
        });
        role.value = 'student';
        Get.offNamed(Routes.STUDENT_DASHBOARD);
      }
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn(
        scopes: [
          'profile',
          'email'
        ],
        clientId:
            '533549838280-3v9jhurhoh441fvsunek3i4jfo8lr7ge.apps.googleusercontent.com',
      ).signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;


      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      authentication=true;
      await _auth.signInWithCredential(credential);
    } catch (e) {
      Get.snackbar('Sign-in error', e.toString());
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn().signOut();
  }
}
