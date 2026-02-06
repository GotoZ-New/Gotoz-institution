import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class BusStatusProvider extends ChangeNotifier {
  bool isLoading = true;
  FlutterSecureStorage storage = const FlutterSecureStorage();
  String institutionId = "";
  reachedshimmer() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2), () {});
    isLoading = false;
    notifyListeners();
  }

  Stream<List<BusModel>> reachedBus(institutionId) {
    final CollectionReference noticeCollection =
        FirebaseFirestore.instance.collection(institutionId);
    final Query gateKeeperStatus =
        noticeCollection.where("gate_keeper_status", isEqualTo: "INSIDE");
    return gateKeeperStatus.snapshots().map(_noticeListFromSnapshot);
  }

  Stream<List<BusModel>> notReachedBus(id) {
    final CollectionReference noticeCollection =
        FirebaseFirestore.instance.collection(id);
    final Query gateKeeperStatus =
        noticeCollection.where("gate_keeper_status", isEqualTo: "OUTSIDE");
    return gateKeeperStatus.snapshots().map(_noticeListFromSnapshot);
  }

  List<BusModel> _noticeListFromSnapshot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return BusModel(
          busNo: doc.get("bus_number"), driverName: doc.get("driver_name"));
    }).toList();
  }

  getInstitutionId() async {
    var id = await storage.read(key: "institution_id");
    institutionId = id!;
    print(id);
    return id;
  }
}

class BusModel {
  final String busNo;
  final String driverName;

  BusModel({required this.busNo, required this.driverName});
}
