import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/shared_preference_helper.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/binary/binary_trade_history_response_model.dart';
import 'package:vinance/data/model/binary/binary_trade_response.dart';
import 'package:vinance/data/model/binary/order_trade_response_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/model/market/market_data_list_model.dart';
import 'package:vinance/data/repo/binary/binary_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class BinaryTradeController extends GetxController {
  BinaryRepo repo;
  BinaryTradeController() : repo = Get.find();

  int currentIndex = 0;

  changeTabIndex(int value) {
    currentIndex = value;
    update();
  }

  initialData() async {
    isLoading = true;
    activeCoin = MarketPairSingleData(id: -1);
    maxTradeCoinPair = [];
    minTradeCoinPair = [];
    runningTrades = [];
    closedTrades = [];
    direction = "-1";
    amountController.text = "";
    tradeDuration = [];
    update();
    await getBinaryData(shouldLoading: true);
  }

  void changeActiveCoin(MarketPairSingleData coin) {
    isChartShow = false;
    tradeDuration = [];
    update();
    Future.delayed(
      const Duration(seconds: 1),
      () {
        activeCoin = coin;
        tradeDuration.addAll(coin.binaryTradeDuration ?? []);
        isChartShow = true;
        update();
      },
    );
  }

  bool isChartShow = false;
  MarketPairSingleData activeCoin = MarketPairSingleData(id: -1);

  List<MarketPairSingleData> maxTradeCoinPair = [];
  List<MarketPairSingleData> minTradeCoinPair = [];
  List<TradeHistoryData> runningTrades = [];
  List<TradeHistoryData> closedTrades = [];
  bool isTimerShow = false;

  bool isLoading = false;
  Future<void> getBinaryData({bool shouldLoading = false}) async {
    isLoading = shouldLoading;
    direction = "-1";
    amountController.text = "";
    update();
    try {
      ResponseModel response = await repo.getBinaryData();
      if (response.statusCode == 200) {
        BinaryTradeResponseModel model = BinaryTradeResponseModel.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          activeCoin = model.data?.activeCoin ?? MarketPairSingleData(id: -1);
          maxTradeCoinPair = model.data?.maxTradeCoinPairs ?? [];
          minTradeCoinPair = model.data?.minTradeCoinPairs ?? [];
          runningTrades = model.data?.runningTrades ?? [];
          if (runningTrades.isNotEmpty) {
            isTimerShow = true;
            // if (runningTrades.first.winStatus == '0') {
            //   isTimerShow = false;
            // } else {
            //   isTimerShow = true;
            // }
          } else {
            isTimerShow = false;
          }
          closedTrades = model.data?.closedTrades ?? [];
          tradeDuration = activeCoin.binaryTradeDuration ?? [];
          selectedTradeDuration = tradeDuration.first;
          isChartShow = true;
          update();
          printx("runningTrades ${runningTrades.length}");
          if (runningTrades.isNotEmpty) {
            binaryTrade = runningTrades.first;
            amountController.text = binaryTrade?.amount ?? "";
            direction = binaryTrade?.direction ?? "-1";
          }
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      isLoading = false;
      update();
    }
  }

  List<String> tradeDuration = [];
  String selectedTradeDuration = "";
  double getAmount = 0.0;
  selectDuration(String duration) {
    selectedTradeDuration = duration;
    update();
  }

  TextEditingController amountController = TextEditingController();
  String direction = "-1"; // "higher" or "lower";

  bool isSubmitLoading = false;
  TradeHistoryData? binaryTrade;
  Future<dynamic> orderTrade() async {
    if (direction == "-1") {
      CustomSnackBar.error(errorList: ["Please select a direction"]);
    }

    if (runningTrades.isNotEmpty) {
      CustomSnackBar.error(errorList: ["Already a trade running"]);
      return;
    }
    isSubmitLoading = true;
    update();
    try {
      ResponseModel response = await repo.orderTrade(
        amount: amountController.text,
        pairCoinId: activeCoin.id.toString(),
        duration: selectedTradeDuration,
        direction: direction,
      );
      if (response.statusCode == 200) {
        OrderTradeResponseModel model = OrderTradeResponseModel.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          isTimerShow = true;
          update();
          await getBinaryData(shouldLoading: false);
          Get.back();
          CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      isSubmitLoading = false;
      update();
    }

    return -1;
  }

  Future<void> completeOrder() async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel response = await repo.completeTrade(binaryID: binaryTrade?.id.toString() ?? "-1");
      if (response.statusCode == 200) {
        BinaryTradeResponseModel model = BinaryTradeResponseModel.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          isTimerShow = false;
          binaryTrade = null;
          runningTrades = [];
          update();
          
          CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
        } else {
          // CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      await getBinaryData(shouldLoading: false);
      isSubmitLoading = false;
      update();
    }
  }

  void changeDirection(String direct) {
    direction = direct;
    update();
  }

  calculateFixedAmount(double amount) {
    double percentage = amount + (amount * double.parse(activeCoin.binaryTradeProfit.toString()) / 100);
    getAmount = StringConverter.formatDouble(percentage.toString(), precision: 8);
    update();
  }

  void resetNGotoHistory() {
    allTrades = [];
    page = 0;
    nextPageUrl;
    update();
    Get.toNamed(RouteHelper.binaryTradeHistoryScreen);
  }

  List<TradeHistoryData> allTrades = [];
  int page = 0;
  String? nextPageUrl;

  Future<void> getHistoryData() async {
    page = page + 1;
    if (page == 1) {
      allTrades = [];
      nextPageUrl = null;
      isLoading = true;
    }
    update();
    try {
      ResponseModel response = await repo.getBinaryHistory(page);
      if (response.statusCode == 200) {
        AllBinaryTradeResponseModel model = AllBinaryTradeResponseModel.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          allTrades.addAll(model.data?.trades?.data ?? []);
          nextPageUrl = model.data?.trades?.nextPageUrl;
          update();
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    } finally {
      isLoading = false;
      update();
    }
  }

  bool checkUserIsLoggedInOrNot() {
    return repo.apiClient.sharedPreferences.getBool(SharedPreferenceHelper.rememberMeKey) ?? false;
  }

  bool hasNext() {
    return nextPageUrl != null && nextPageUrl!.isNotEmpty && nextPageUrl != 'null' ? true : false;
  }
}
