import 'dart:convert';

import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/authorization/authorization_response_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class AdvertisementHistoryController extends GetxController {
  AdvertisementRepo repo;
  AdvertisementHistoryController({required this.repo});

  bool isLoading = false;
  int page = 0;
  String? nextPageUrl;
  List<AdvertisementModel> advertisements = [];

  void initialData() {
    isLoading = true;
    page = 0;
    nextPageUrl;
    advertisements = [];
    update();
    getAdvertisementHistory();
  }

  void getAdvertisementHistory() async {
    page = page + 1;

    update();
    try {
      ResponseModel responseModel = await repo.getAdvertisementsHistory(page);
      if (responseModel.statusCode == 200) {
        AdvertisementHistoryResponseModel model = AdvertisementHistoryResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == 'success') {
          if (page == 1) {
            advertisements = [];
          }
          advertisements.addAll(model.data?.ads?.data ?? []);
          nextPageUrl = model.data?.ads?.nextPageUrl;
          printx(advertisements.length);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      }
    } catch (e) {
      printx(e);
    } finally {
      isLoading = false;
      update();
    }
  }

  //

  bool isEnableLoading = false;
  void updateAdsStatus(String id) async {
    isEnableLoading = true;
    page = 0;
    update();
    try {
      ResponseModel responseModel = await repo.advertisementStatusChange(id: id);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == 'success') {
          getAdvertisementHistory();
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      }
    } catch (e) {
      printx(e);
    } finally {
      Get.back();
      isEnableLoading = false;
      update();
    }
  }

  bool hasNext() {
    return nextPageUrl != null && nextPageUrl!.isNotEmpty && nextPageUrl != 'null' ? true : false;
  }
}
