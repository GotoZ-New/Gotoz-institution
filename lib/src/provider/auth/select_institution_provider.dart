import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../api/model/institution_model.dart';
import '../../api/repo/auth/auth_repo.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../screens/auth_screen/login_screen/login_screen.dart';

class SelectInstitutionProvider extends ChangeNotifier {
  bool isButtonEnabled = false;
  bool isLoad = false;
  bool isError = false;

  String errorMessage = "";

  TextEditingController institutionController = TextEditingController();
  List<String> institutionData = [];
  int initialIndex = -1;

  List<String> searchInstitutionList = [];
  InstitutionModel? institutionModel;

  FlutterSecureStorage storage = const FlutterSecureStorage();
  loadData(context) async {
    isButtonEnabled = false;
    isLoad = true;
    initialIndex = -1;

    institutionController.text = "";
    searchInstitutionList = List.from(institutionData);
    notifyListeners();
    loaderDialog(context);
    var response = await AuthRepository().institutionGetApi();
    isLoad = false;
    notifyListeners();

    Navigator.pop(context);

    if (response.statusCode == 200) {
      isError = false;
      final item = json.decode(response.body);
      institutionModel = InstitutionModel.fromMap(item);
      searchInstitutionList.clear();
      institutionData.clear();
      for (int i = 0; i < institutionModel!.records.length; i++) {
        searchInstitutionList.add(institutionModel!.records[i].institutionName);
        institutionData.add(institutionModel!.records[i].institutionName);
      }
    } else {
      if (response.statusCode == 111) {
        isError = true;
        errorMessage = response.body;
      }
    }
    notifyListeners();
  }

  onItemChanged(String value) {
    initialIndex = -1;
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

  void onTextChanged(String value) {
    initialIndex = -1;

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

  void listTileTapped(int index) {
    initialIndex = index;
    if (initialIndex != -1) {
      isButtonEnabled = true;
    } else {
      isButtonEnabled = false;
    }
    notifyListeners();
  }

  void onTap(index) {
    initialIndex = index;

    institutionController.text = searchInstitutionList[index];
    institutionController.selection = TextSelection.fromPosition(
        TextPosition(offset: institutionController.text.length));
    onItemChanged(searchInstitutionList[index]);
    if (searchInstitutionList.contains(institutionController.text)) {
      isButtonEnabled = true;
    } else {
      isButtonEnabled = false;
    }
    notifyListeners();
  }

  confirmTapped(BuildContext context) async {
    await storage.write(
        key: LocalStorageConstant.institutionId,
        value: institutionModel!
            .records[
                institutionData.indexOf(searchInstitutionList[initialIndex])]
            .institutionId
            .toString());
    navigationToScreen(
        context,
        LoginScreen(
          institutionId: institutionModel!
              .records[
                  institutionData.indexOf(searchInstitutionList[initialIndex])]
              .institutionId
              .toString(),
        ));
  }

  void saveCategory(String category) async {
    await storage.write(key: LocalStorageConstant.category, value: category);
  }
}
