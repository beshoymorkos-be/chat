import 'package:chat/core/error/app_exception.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
@singleton
class AuthFirebaseData {
  static CollectionReference <UserModel> getUserCollection() =>
      FirebaseFirestore.instance.collection('users').withConverter(
        fromFirestore: (docsnapshot, _) =>
            UserModel.fromJson(docsnapshot.data()!),
        toFirestore: (userModel, _) => userModel.toJson(),);

  Future<String> register(UserModel userModel) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
          email: userModel.email, password: userModel.password);
      final user = UserModel(id: credential.user!.uid,
          rooms: [],
          name: userModel.name,
          email: userModel.email,
          password: '');

      print("✅ Created user: ${user.toJson()}");
      final userCollection = getUserCollection();
      await userCollection.doc(user.id).set(user);
      return credential.user!.uid;
    } on FirebaseAuthException catch (e) {
      throw RemoteException(e.message ?? 'Failed to Register');
    }
  }
  Future<UserModel>login(UserModel userModel)async{
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: userModel.email, password: userModel.password);
      final userCollection = getUserCollection();
      final docSnap = await userCollection.doc(credential.user!.uid).get();
      return docSnap.data()!;
    }on FirebaseAuthException catch(e){
      throw RemoteException(e.message??'failed to login');
    }
  }
  Future<void>logOut()=>FirebaseAuth.instance.signOut();

  Future<void> updateUser( UserModel user) async{
    CollectionReference<UserModel> usersCollection = getUserCollection();
    return usersCollection.doc(user.id).update({
      'rooms': user.rooms.map((room) => room.toJson()).toList(),
    }
    );
  }
  Future<UserModel>getRooms(String userId)async {
    try {
      final roomCollections = getUserCollection();
      final qurySnap = await roomCollections.doc(userId).get();
      return qurySnap.data()!;
    } catch(e){
      throw RemoteException(e.toString());
    }
  }
}