import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:galibebe/models/Ayuda.dart';

class ApiAyudas {

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String path;
  late CollectionReference<Map<String, dynamic>> ref;

  ApiAyudas(this.path) {
    ref = _db.collection(path);
  }
  Future<QuerySnapshot<Map<String, dynamic>>> getDataCollection() {
    return ref.get();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamDataCollection() {
    return ref.snapshots();
  }
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocumentById(String id) {
    return ref.doc(id).get();
  }

 final StreamController<List<Ayuda>> _streamAyudaController =
      StreamController<List<Ayuda>>.broadcast();
 Function(List<Ayuda>) get ayudasSink => _streamAyudaController.sink.add;
 Stream<List<Ayuda>> get ayudasStream => _streamAyudaController.stream;
 dispose() {
  _streamAyudaController.close();
 }


}