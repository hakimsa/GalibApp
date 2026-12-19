import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:galibebe/Bolcs/Api.dart';
import 'package:galibebe/models/Ayuda.dart';


class ProviderAyuda {
  int poularesPage = 0;
  bool _estaCargando = false;

//FirebaseFirestore.instance.collection("ayudas").snapshots()
  final _ayudasStreamController = StreamController<List<Ayuda>>.broadcast();

  Function(List<Ayuda>) get ayudasSink =>
      _ayudasStreamController.sink.add;

  Stream<List<Ayuda>> get ayudaStream =>
      _ayudasStreamController.stream;

  void disposeStreams() {
    _ayudasStreamController.close();
  }

  Future<List<Ayuda>> getAyudas() async {
    final snapshot =
        await FirebaseFirestore.instance.collection("ayudas").get();
    return snapshot.docs
        .map((doc) => Ayuda.fromMap(
            Map<String, dynamic>.from(doc.data()), doc.id))
        .toList();
  }


  List<Ayuda> ayudas = <Ayuda>[];
  ApiAyudas _api = ApiAyudas("ayudas");
  Future<List<Ayuda>> fetchProducts() async {
    var result = await _api.getDataCollection();
    ayudas = result.docs
        .map((doc) => Ayuda.fromMap(
            Map<String, dynamic>.from(doc.data()), doc.id))
        .toList();
    return ayudas;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> fetchAyudasStream() {
    return _api.streamDataCollection();
  }

  Future<Ayuda> getProductById(String id) async {
    var doc = await _api.getDocumentById(id);
    return Ayuda.fromMap(Map<String, dynamic>.from(doc.data()!), doc.id);
  }

}