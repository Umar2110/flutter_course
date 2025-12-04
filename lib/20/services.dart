import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  //get collection of notes
  final CollectionReference notes = FirebaseFirestore.instance.collection(
    'notes',
  );

  // add note
  Future<void> addnote(String note) {
    print('\n ________data to be added  is : $note _________');
    return notes.add({'notes': note, 'timestamp': Timestamp.now()});
  }
}
