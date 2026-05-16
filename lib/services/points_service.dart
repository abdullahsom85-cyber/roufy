import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PointsService {
  static final _db = FirebaseFirestore.instance;

  static String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  static DocumentReference? get _userDoc =>
      _uid != null ? _db.collection('users').doc(_uid) : null;

  // ── تحميل بيانات اليوزر ──────────────────────────────────
  static Future<Map<String, dynamic>> loadUserData() async {
    try {
      final doc = await _userDoc?.get();
      if (doc != null && doc.exists) {
        return doc.data() as Map<String, dynamic>;
      }
    } catch (_) {}
    return {'points': 0, 'totalSpent': 0.0, 'orders': []};
  }

  // ── إضافة نقاط بعد الأوردر ───────────────────────────────
  static Future<void> addOrder({
    required List<Map<String, dynamic>> items,
    required double total,
    required int pointsEarned,
  }) async {
    if (_userDoc == null) return;
    try {
      final order = {
        'items': items,
        'total': total,
        'pointsEarned': pointsEarned,
        'date': FieldValue.serverTimestamp(),
      };

      await _userDoc!.set({
        'points': FieldValue.increment(pointsEarned),
        'totalSpent': FieldValue.increment(total),
        'orders': FieldValue.arrayUnion([order]),
        'displayName': FirebaseAuth.instance.currentUser?.displayName ?? '',
        'email': FirebaseAuth.instance.currentUser?.email ?? '',
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      // ignore errors silently
    }
  }

  // ── إنشاء ملف المستخدم عند التسجيل ─────────────────────────
  static Future<void> createUserProfile() async {
    if (_userDoc == null) return;
    try {
      final doc = await _userDoc!.get();
      if (!doc.exists) {
        await _userDoc!.set({
          'points': 0,
          'totalSpent': 0.0,
          'orders': [],
          'tier': 'Bronze',
          'displayName':
              FirebaseAuth.instance.currentUser?.displayName ?? '',
          'email': FirebaseAuth.instance.currentUser?.email ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (_) {}
  }

  // ── حساب الـ tier بناءً على النقاط ──────────────────────────
  static String getTier(int points) {
    if (points >= 5000) return 'Platinum';
    if (points >= 2000) return 'Gold';
    if (points >= 500) return 'Silver';
    return 'Bronze';
  }

  static String getTierAr(int points) {
    if (points >= 5000) return 'بلاتيني';
    if (points >= 2000) return 'ذهبي';
    if (points >= 500) return 'فضي';
    return 'برونزي';
  }

  static int nextTierPoints(int points) {
    if (points >= 5000) return 5000;
    if (points >= 2000) return 5000;
    if (points >= 500) return 2000;
    return 500;
  }
}
