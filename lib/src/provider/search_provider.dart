import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../api/model/institution_model.dart';
import '../api/repo/api_route.dart';
import '../api/repo/auth/auth_repo.dart';
import '../helper/utils/loader_dialog.dart';
import '../helper/utils/navigation.dart';
import '../screens/auth_screen/login_screen/login_screen.dart';

class SearchProvider extends ChangeNotifier {
  bool isButtonEnabled = false;
  TextEditingController institutionController = TextEditingController();
  List<String> institutionData = [];
  int initialIndex = 0;
  APIRoute apiRoute = APIRoute();
  List<String> searchInstitutionList = [];
  InstitutionModel? institutionModel;

  loadData(context) async {
    isButtonEnabled = false;
    institutionController.text = "";
    searchInstitutionList = List.from(institutionData);
    loaderDialog(context);
    var response = await AuthRepository().institutionGetApi();

    Navigator.pop(context);
    if (response.statusCode == 200) {
      final item = json.decode(response.body);
      institutionModel = InstitutionModel.fromMap(item);
      searchInstitutionList.clear();
      institutionData.clear();
      for (int i = 0; i < institutionModel!.records.length; i++) {
        searchInstitutionList.add(institutionModel!.records[i].institutionName);
        institutionData.add(institutionModel!.records[i].institutionName);
      }
    }
    notifyListeners();
  }

  onItemChanged(String value) {
    initialIndex = 0;

    searchInstitutionList = institutionData
        .where((string) => string.toLowerCase().contains(value.toLowerCase()))
        .toList();

    if (searchInstitutionList.contains(institutionController.text)) {
      isButtonEnabled = true;
    } else {
      isButtonEnabled = false;
    }
    notifyListeners();
  }

  void onTap(index) {
    initialIndex = index;
    institutionController.selection = TextSelection.fromPosition(
        TextPosition(offset: institutionController.text.length));
    // onItemChanged(searchInstitutionList[index]);
    if (searchInstitutionList.contains(institutionController.text)) {
      isButtonEnabled = true;
    } else {
      isButtonEnabled = false;
    }
    notifyListeners();
  }

  void listTileTapped(int index) {
    institutionController.text = searchInstitutionList[index];
    institutionController.selection = TextSelection.fromPosition(
        TextPosition(offset: institutionController.text.length));

    var temp = searchInstitutionList[index];
    searchInstitutionList.clear();
    searchInstitutionList.add(temp);
    initialIndex = 0;
    if (searchInstitutionList.contains(institutionController.text)) {
      isButtonEnabled = true;
    } else {
      isButtonEnabled = false;
    }
    notifyListeners();
  }

  void confirmTapped(BuildContext context) async {
    FlutterSecureStorage storage = const FlutterSecureStorage();
    await storage.write(
        key: "institution_id",
        value: institutionModel!
            .records[institutionData.indexOf(institutionController.text)]
            .institutionId
            .toString());
    navigationToScreen(
        context,
        LoginScreen(
          institutionId: institutionModel!
              .records[institutionData.indexOf(institutionController.text)]
              .institutionId,
        ));
  }
}
