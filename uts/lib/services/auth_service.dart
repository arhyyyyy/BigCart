import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uts/models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Register with email and password
  Future<Map<String, dynamic>> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      // Create user with Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      User? user = userCredential.user;
      
      if (user != null) {
        // Create user model
        UserModel userModel = UserModel(
          uid: user.uid,
          email: email.trim(),
          phone: phone.trim(),
          createdAt: DateTime.now(),
        );

        // Save user data to Firestore
        await _firestore
            .collection('users')
            .doc(user.uid)
            .set(userModel.toMap());

        return {
          'success': true,
          'message': 'Registrasi berhasil!',
          'user': user,
        };
      }

      return {
        'success': false,
        'message': 'Registrasi gagal. Silakan coba lagi.',
      };
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      
      switch (e.code) {
        case 'weak-password':
          errorMessage = 'Password terlalu lemah. Minimal 6 karakter.';
          break;
        case 'email-already-in-use':
          errorMessage = 'Email sudah terdaftar. Silakan login.';
          break;
        case 'invalid-email':
          errorMessage = 'Format email tidak valid.';
          break;
        case 'operation-not-allowed':
          errorMessage = 'Operasi tidak diizinkan.';
          break;
        default:
          errorMessage = 'Terjadi kesalahan: ';
      }

      return {
        'success': false,
        'message': errorMessage,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan: ',
      };
    }
  }

  // Sign in with email and password
  Future<Map<String, dynamic>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      return {
        'success': true,
        'message': 'Login berhasil!',
        'user': userCredential.user,
      };
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'Email tidak ditemukan. Silakan registrasi.';
          break;
        case 'wrong-password':
          errorMessage = 'Password salah.';
          break;
        case 'invalid-email':
          errorMessage = 'Format email tidak valid.';
          break;
        case 'user-disabled':
          errorMessage = 'Akun ini telah dinonaktifkan.';
          break;
        case 'invalid-credential':
          errorMessage = 'Email atau password salah.';
          break;
        default:
          errorMessage = 'Terjadi kesalahan: ';
      }

      return {
        'success': false,
        'message': errorMessage,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan: ',
      };
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get user data from Firestore
  Future<UserModel?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      
      if (doc.exists) {
        return UserModel.fromSnapshot(doc);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Update user data in Firestore
  Future<bool> updateUserData({
    required String uid,
    String? email,
    String? phone,
  }) async {
    try {
      Map<String, dynamic> updateData = {
        'updatedAt': Timestamp.now(),
      };

      if (email != null) updateData['email'] = email;
      if (phone != null) updateData['phone'] = phone;

      await _firestore.collection('users').doc(uid).update(updateData);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Delete user account
  Future<Map<String, dynamic>> deleteAccount() async {
    try {
      User? user = currentUser;
      if (user != null) {
        // Delete from Firestore
        await _firestore.collection('users').doc(user.uid).delete();
        
        // Delete from Auth
        await user.delete();
        
        return {
          'success': true,
          'message': 'Akun berhasil dihapus',
        };
      }
      
      return {
        'success': false,
        'message': 'Tidak ada user yang login',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error menghapus akun: ',
      };
    }
  }

  // Send password reset email
  Future<Map<String, dynamic>> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return {
        'success': true,
        'message': 'Email reset password telah dikirim',
      };
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'Email tidak ditemukan';
          break;
        case 'invalid-email':
          errorMessage = 'Format email tidak valid';
          break;
        default:
          errorMessage = 'Terjadi kesalahan: ';
      }
      
      return {
        'success': false,
        'message': errorMessage,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan: ',
      };
    }
  }
}
