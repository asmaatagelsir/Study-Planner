import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
//The goals collection
final CollectionReference<Map<String, dynamic>> _goals = FirebaseFirestore.instance.collection('goals');
Future<void> initDatabase()async{
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}
Future<String> insertGoal(Map<String, dynamic> goal) async{
  final document = await _goals.add({
    'subject': goal['subject'],
    'hours': goal['hours'],
    'done': goal['done'],
    'createdAt': DateTime.now().millisecondsSinceEpoch,
  });

  return document.id;
}
// read goals older first each one with its document id 
Future<List<Map<String, dynamic>>> getGoals() async{
  final snapshot = await _goals.get();
  final goals = snapshot.docs.map((doc) {
    return {...doc.data(), 'id': doc.id};
  }).toList();

// sort
  goals.sort((a, b) {
    final aCreatedAt = (a['createdAt'] ?? 0) as num;
    final bCreatedAt = (b['createdAt'] ?? 0) as num;
    return aCreatedAt.compareTo(bCreatedAt);
  });

  return goals;
}
// update goal
Future<void> updateGoal(String id, bool done) async{
  await _goals.doc(id).update({'done': done});
}
// delete goal
Future<void> deleteGoal (String id) async{
  await _goals.doc(id).delete();
}
