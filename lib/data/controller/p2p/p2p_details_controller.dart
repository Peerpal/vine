import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/authorization/authorization_response_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/model/p2p/complete_trade_response_model.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/model/p2p/trade_send_message_response.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class P2pDetailsController extends GetxController {
  P2pRepo repo;
  String tradeId;
  P2pDetailsController({required this.tradeId}) : repo = Get.find();

  String receiverId = "-1";
  String userId = "-1";
  bool isLoading = true;
  bool isBuyer = false;
  bool isTimeExpireForSeller = false;
  String timeLeftInMin = "";

  TradeDetailsData details = TradeDetailsData();
  TradeData trade = TradeData(id: '-1');
  List<TradeMessage> messages = [];

  Future<void> loadDetails({bool shouldLoading = false}) async {
    userId = repo.apiClient.getUserID();
    isLoading = shouldLoading;
    messages = [];
    update();
    try {
      ResponseModel responseModel = await repo.getDetails(tradeId);
      if (responseModel.statusCode == 200) {
        P2PTradeDetailsResponseModel model = P2PTradeDetailsResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          details = model.data ?? TradeDetailsData();
          trade = model.data?.trade ?? TradeData(id: '-1');
          messages.addAll(model.data?.messages ?? []);
          isBuyer = model.data?.trade?.buyerId == repo.apiClient.getUserID() ? true : false;
          isTimeExpireForSeller = details.paymentTimeRemind == "0" ? true : false;
          timeLeftInMin = details.paymentTimeRemind ?? "";
          if (model.data?.trade?.sellerId == userId) {
            receiverId = model.data?.trade?.buyerId ?? "-1";
          } else {
            receiverId = model.data?.trade?.sellerId ?? "-1";
          }
          update();
        } else {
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

// cancel
  bool isCancelLoading = false;
  Future<void> cancelTrade() async {
    isCancelLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.cancelTrade(tradeId);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          Get.back();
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
      isCancelLoading = false;
      update();
    }
  }

// dispute
  bool isDisputeLoading = false;
  Future<void> disputeTrade() async {
    isDisputeLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.disputeTrade(tradeId);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          Get.back();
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
      isDisputeLoading = false;
      update();
    }
  }

// paid

  Future<void> paid() async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.paidTrade(id: tradeId);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          loadDetails(shouldLoading: false);
          update();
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

// release
  Future<void> releaseTrade() async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.releaseTrade(id: tradeId);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          loadDetails(shouldLoading: false);
          update();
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

// feedback
  Future<void> feedBack({required String type, required String comment}) async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.feedBackTrade(
        id: tradeId,
        type: type == "1" ? "1" : "0",
        comment: comment,
      );
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          loadDetails(shouldLoading: false);
          update();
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

  bool isDeleteFeedBack = false;
  Future<void> feedBackDelete({String feedbackID = ""}) async {
    isDeleteFeedBack = true;
    update();
    try {
      ResponseModel responseModel = await repo.deleteFeedBackTrade(feedbackID);
      if (responseModel.statusCode == 200) {
        AuthorizationResponseModel model = AuthorizationResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          // Update your UI with the data from the responseModel
          loadDetails(shouldLoading: false);
          update();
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
      isDeleteFeedBack = false;
      update();
    }
  }

  ScrollController scrollController = ScrollController();
// send message
  bool isSubmitLoading = false;
  Future<void> sendMessage(String msg) async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel responseModel = await repo.sendMessageTrade(id: tradeId, message: msg);
      if (responseModel.statusCode == 200) {
        TradeSendMessageResponseModel model = TradeSendMessageResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == "success") {
          if (model.data != null) {
            addNewMessage(model.data!);
          }
          // loadDetails(shouldLoading: false);
          update();
          // CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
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

  void addNewMessage(TradeMessage newMsg) {
    messages.insert(0, newMsg);
    scrollController.animateTo(scrollController.position.maxScrollExtent + 20, curve: Curves.easeInOut, duration: const Duration(microseconds: 200));
    update();
  }

  void cleanMessageList() {
    messages = [];
    update();
  }
}
