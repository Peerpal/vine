import 'dart:convert';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/model/p2p/complete_trade_response_model.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class P2pHistoryController extends GetxController {
  P2pRepo repo;
  P2pHistoryController() : repo = Get.find();
  //
  bool isLoading = false;
  List<TradeData> tradeList = [];
  String? nextPageUrl;
  int page = 0;
  String userId = "-1";
  //
  int currentIndex = 0;
  void initialData() async {
    isLoading = true;
    page = 0;
    nextPageUrl = null;
    tradeList = [];
    userId = repo.apiClient.getUserID();
    if (currentIndex == 0) {
      await fetchRunningTradeHistory();
    } else {
      await fetchCompleteTradeHistory();
    }
  }

  changeIndex(int index) {
    currentIndex = index;
    isLoading = true;
    page = 0;
    nextPageUrl = null;
    update();
    if (index == 0) {
      fetchRunningTradeHistory();
    } else {
      fetchCompleteTradeHistory();
    }
  }

  void paginationData() {
    if (currentIndex == 0) {
      fetchRunningTradeHistory();
    } else {
      fetchCompleteTradeHistory();
    }
  }

  Future<void> fetchRunningTradeHistory({bool shouldLoading = true}) async {
    page = page + 1;
    isLoading = shouldLoading;
    if (page == 1) {
      tradeList = [];
    }
    update();
    try {
      ResponseModel responseModel = await repo.getAllData(page, isRunning: true);
      if (responseModel.statusCode == 200) {
        TradeHistoryResponseModel model = TradeHistoryResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          nextPageUrl = model.data?.trades?.nextPageUrl;
          tradeList.addAll(model.data?.trades?.data ?? []);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [responseModel.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchCompleteTradeHistory({bool shouldLoading = true}) async {
    page = page + 1;
    isLoading = shouldLoading;
    if (page == 1) {
      tradeList = [];
    }
    update();
    try {
      ResponseModel responseModel = await repo.getAllData(page, isRunning: false);
      if (responseModel.statusCode == 200) {
        TradeHistoryResponseModel model = TradeHistoryResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          nextPageUrl = model.data?.trades?.nextPageUrl;
          tradeList.addAll(model.data?.trades?.data ?? []);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [responseModel.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      isLoading = false;
      update();
    }
  }

  bool hasNext() {
    return nextPageUrl != null && nextPageUrl!.isNotEmpty && nextPageUrl != 'null' ? true : false;
  }
}
