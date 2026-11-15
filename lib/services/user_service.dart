import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import '../config.dart';

const List<String> kEstados = [
  'UF', 'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'ES', 'GO', 'MA', 'MT',
  'MS', 'MG', 'PA', 'PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS', 'RO',
  'RR', 'SC', 'SP', 'SE', 'TO', 'DF',
];
const List<String> kSexos = ['Sexo', 'Masculino', 'Feminino'];

class UserProfileData {
  final String username;
  final String crm;
  final String estado;
  final String sexo;
  final String email;

  const UserProfileData({
    required this.username,
    required this.crm,
    required this.estado,
    required this.sexo,
    required this.email,
  });

  // Mantém os mesmos nomes de campos do app Java original (UserProfile).
  Map<String, Object?> toMap() => {
        'username': username,
        'crm': crm,
        'estados': estado,
        'sexo': sexo,
        'email': email,
      };

  factory UserProfileData.fromMap(Map<dynamic, dynamic> m) => UserProfileData(
        username: (m['username'] ?? '').toString(),
        crm: (m['crm'] ?? '').toString(),
        estado: (m['estados'] ?? '').toString(),
        sexo: (m['sexo'] ?? '').toString(),
        email: (m['email'] ?? '').toString(),
      );
}

/// Perfil do médico salvo em users/{uid} no Realtime Database.
class UserService {
  static FirebaseDatabase get _db => kDatabaseUrl.isEmpty
      ? FirebaseDatabase.instance
      : FirebaseDatabase.instanceFor(app: Firebase.app(), databaseURL: kDatabaseUrl);

  static DatabaseReference _ref(String uid) => _db.ref('users/$uid');

  static Future<UserProfileData?> load(String uid) async {
    final snap = await _ref(uid).get().timeout(const Duration(seconds: 10));
    if (!snap.exists || snap.value is! Map) return null;
    return UserProfileData.fromMap(snap.value as Map);
  }

  static Future<void> save(String uid, UserProfileData data) =>
      _ref(uid).set(data.toMap()).timeout(const Duration(seconds: 10));

  static Future<void> delete(String uid) =>
      _ref(uid).remove().timeout(const Duration(seconds: 10));
}
