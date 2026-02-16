import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/authorization/authorization_response_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class P2pRequestController extends GetxController {
  P2pRepo repo;
  String tradeId;
  String type;
  P2pRequestController({required this.tradeId, required this.type}) : repo = Get.find();

  String userId = "-1";
  bool isLoading = true;
  bool isBuyer = false;
  TextEditingController sellController = TextEditingController();
  TextEditingController buyController = TextEditingController();

  TradeDetailsData details = TradeDetailsData();
  AdvertisementModel advertisement = AdvertisementModel(id: '-1');
  List<PaymentMethodElement> paymentMethods = [];
  PaymentMethodElement? selectedPaymentMethod;
  selectPaymentMethod(PaymentMethodElement method) {
    selectedPaymentMethod = method;
    update();
    printx(selectedPaymentMethod?.id);
  }

  Future<void> loadDetails({bool shouldLoading = false}) async {
    userId = repo.apiClient.getUserID();
    paymentMethods = [];
    isLoading = shouldLoading;
    update();
    try {
      ResponseModel responseModel = await repo.getTradeRequestData(id: tradeId, type: type);
      if (responseModel.statusCode == 200) {
        P2PTradeDetailsResponseModel model = P2PTradeDetailsResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          details = model.data ?? TradeDetailsData();
          advertisement = model.data?.ad ?? AdvertisementModel();
          paymentMethods.insert(0, PaymentMethodElement(adId: '-1', id: '-1', paymentMethod: PaymentMethodPaymentMethod(name: MyStrings.selectOne)));
          paymentMethods.addAll(advertisement.paymentMethods ?? []);
          selectedPaymentMethod = paymentMethods.first;
          update();
          // CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
        } else {
          Get.back();
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [responseModel.message]);
      }
    } catch (e) {
      printx('e');
    } finally {
      isLoading = false;
      update();
    }
  }

  calculateAmount(double amount, {bool isSell = false}) {
    double price = StringConverter.formatDouble(advertisement.price ?? '0.0', precision: 8);
    double rate = StringConverter.formatDouble(advertisement.asset?.rate ?? '0.0', precision: 4);
    double min = StringConverter.formatDouble(advertisement.minimumAmount ?? '0.0', precision: 8);
    double max = StringConverter.formatDouble(advertisement.maximumAmount ?? '0.0', precision: 8);

    double convertedAmount;
    if (isSell) {
      convertedAmount = amount * rate;
      buyController.text = convertedAmount.toString();
      isValid = convertedAmount > min && convertedAmount < max;
    } else {
      convertedAmount = (amount / price).toPrecision(4);
      sellController.text = convertedAmount.toString();
      isValid = amount > min && amount < max;
    }

    update();
  }

  bool isValid = false;

// send message
  bool isSubmitLoading = false;
  Future<void> submit() async {
    if (buyController.text == "0.0" || buyController.text.isEmpty) {
      CustomSnackBar.error(errorList: ["The fiat amount field is required"]);
      return;
    }
    if (sellController.text == "0.0" || sellController.text.isEmpty) {
      CustomSnackBar.error(errorList: ["The asset amount field is required"]);
      return;
    }
    if (selectedPaymentMethod?.id == "-1") {
      CustomSnackBar.error(errorList: ["Please select your payment method"]);
      return;
    }

    isSubmitLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.submitTradeRequestData(
        id: tradeId,
        type: details.type ?? "",
        fiatAmount: buyController.text,
        assetAmount: sellController.text,
        paymentMethod: selectedPaymentMethod?.id ?? '',
      );
      if (responseModel.statusCode == 200) {
        P2PTradeDetailsResponseModel model = P2PTradeDetailsResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          Get.toNamed(
            RouteHelper.p2pOrderDetailScreen,
            arguments: model.data?.trade?.id,
          );

          CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [responseModel.message]);
      }
    } catch (e) {
      printx('e');
    } finally {
      isSubmitLoading = false;
      update();
    }
  }
}
