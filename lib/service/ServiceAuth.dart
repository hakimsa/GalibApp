import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

typedef FireBaseListener = void Function(User? user);

class Auth {
  Auth._();

  static Auth? _instance;

  factory Auth.init({
    void Function(User? user)? listener,
  }) {
    final auth = _instance ??= Auth._();
    auth._firebaseSubscription ??=
        FirebaseAuth.instance.authStateChanges().listen((user) {
      for (final callback in auth._firebaseListeners) {
        callback(user);
      }
    });
    if (listener != null) {
      auth._firebaseListeners.add(listener);
    }
    return auth;
  }

  StreamSubscription<User?>? _firebaseSubscription;
  final Set<FireBaseListener> _firebaseListeners = <FireBaseListener>{};

  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  Future<void> dispose() async {
    await _firebaseSubscription?.cancel();
    _firebaseSubscription = null;
    _firebaseListeners.clear();
  }

  void fireBaseListener(FireBaseListener listener) {
    _firebaseListeners.add(listener);
  }

  void removeListener(FireBaseListener listener) {
    _firebaseListeners.remove(listener);
  }

  Future<bool> alreadyLoggedIn([GoogleSignInAccount? googleUser]) async {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) return false;
    if (googleUser == null) return true;
    return firebaseUser.providerData
        .any((provider) => provider.uid == googleUser.id);
  }

  Future<bool> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user?.uid.isNotEmpty ?? false;
    } on FirebaseAuthException {
      return false;
    }
  }

  Future<List<String>> fetchSignInMethodsForEmail({
    required String email,
  }) async {
    try {
      return await FirebaseAuth.instance.fetchSignInMethodsForEmail(email);
    } on FirebaseAuthException {
      return <String>[];
    }
  }

  Future<bool> sendPasswordResetEmail({required String email}) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return true;
    } on FirebaseAuthException {
      return false;
    }
  }

  Future<void> signOut_() async {
    await FirebaseAuth.instance.signOut();
  }
}

final kFirebaseAuth = FirebaseAuth.instance;
final kGoogleSignIn = GoogleSignIn.instance;
final kFirebaseDbRef = FirebaseDatabase.instance.ref();
final kFirebaseStorageRef = FirebaseStorage.instance.ref();
const kAnimationDuration = 300;
