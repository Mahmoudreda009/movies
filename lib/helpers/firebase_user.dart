import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:movies/models/user_dm.dart';

class FirebaseUserUtils {

  static CollectionReference<UserDM> getUsersCollection() {

    return FirebaseFirestore.instance
        .collection(UserDM.collectionName)
        .withConverter<UserDM>(
      fromFirestore: (snapshot, _) =>
          UserDM.fromJson(snapshot.data()!),
      toFirestore: (user, _) => user.toJson(),
    );
  }

  static Future<void> addUser(UserDM user) async {

    await getUsersCollection()
        .doc(user.id)
        .set(user);
  }

  static Future<UserDM?> readUser(String uid) async {

    var doc = await getUsersCollection()
        .doc(uid)
        .get();

    return doc.data();
  }

  static Future<void> updateUser(UserDM user) async {

    await getUsersCollection()
        .doc(user.id)
        .update(user.toJson());
  }

  static Future<void> deleteUser(String uid) async {
    await getUsersCollection().doc(uid).delete();
  }

}
