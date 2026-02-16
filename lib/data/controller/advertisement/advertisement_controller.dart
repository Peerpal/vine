import 'dart:async';
import 'dart:convert';
import 'package:downloadsfolder/downloadsfolder.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_data.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_response.dart';
import 'package:vinance/data/model/advertisement/advertisement_save_response_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class AdvertisementController extends GetxController {
  AdvertisementRepo repo;

  AdvertisementController({required this.repo});

  bool isLoading = true;
  String currency = '';
  String currencySym = '';
  String adsId = '';

  int currentStep = 0;
  changeStep(int current) {
    currentStep = current;
    update();
  }

  int selectedType = 1;
  changeSelectedType(int type) {
    if (currentStep != type) {
      selectedType = type;
    }
    update();
    printx("objectff");
  }

  List<CoinModel> assetList = [];
  List<CoinModel> fiatList = [];

  CoinModel selectedAsset = CoinModel(name: 'Select One', id: '-1');
  CoinModel selectedFiat = CoinModel(name: 'Select One', id: '-1');

  changeSelectedCoin(CoinModel newCoin, bool isFiat) {
    if (newCoin.id != '-1' && editCompletedStep != 3) {
      if (isFiat) {
        selectedFiat = newCoin;
      } else {
        selectedAsset = newCoin;
      }
    }
    update();
  }

  int editCompletedStep = -1;
  initialValue({String? id}) async {
    currency = repo.apiClient.getCurrencyOrUsername();
    currencySym = repo.apiClient.getCurrencyOrUsername(isSymbol: true);
    assetList = [];
    fiatList = [];
    adsId = id ?? '';
    editCompletedStep = -1;
    update();
    await getAdvertisementData();
  }

  Future<void> getAdvertisementData() async {
    try {
      ResponseModel response = await repo.getAdvertisementCreateData(adsId: adsId);
      if (response.statusCode == 200) {
        AdvertisementCreateDataResponseModel model = AdvertisementCreateDataResponseModel.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          assetList.insert(0, CoinModel(symbol: 'Select One', id: '-1'));
          assetList.addAll(model.data?.coins ?? []);
          fiatList.insert(0, CoinModel(symbol: 'Select One', id: '-1'));
          fiatList.addAll(model.data?.currencies ?? []);
          if (model.data?.ad != null) {
            final ads = model.data?.ad;
            if (ads?.asset != null) {
              selectedAsset = assetList.firstWhere((ele) => ele.id == ads?.asset?.id);
            }
            if (ads?.fiat != null) {
              selectedFiat = fiatList.firstWhere((ele) => ele.id == ads?.fiat?.id);
            }
            selectedType = int.parse(ads?.type ?? '1');
            editCompletedStep = int.parse(ads?.completeStep ?? '3');
          }
          update();
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    }
    isLoading = false;
    update();
  }

  bool isSubmitLoading = false;
  void saveAdvertisement() {
    if (editCompletedStep == 3) {
      currentStep = 1;
      update();
      getPaymentInformation();
      return;
    }
    if (currentStep == 0) {
      if (selectedAsset.id == '-1' || selectedFiat.id == '-1') {
        CustomSnackBar.error(errorList: [MyStrings.selectCurrency]);
        isSubmitLoading = false;
        update();
        return;
      }
      saveStep1();
    }
  }

  Future<void> saveStep1() async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel response = await repo.saveAdvertisementForm(
        {
          'step': '1',
          'type': selectedType.toString(),
          'asset': selectedAsset.id,
          'fiat': selectedFiat.id,
        },
        id: adsId.toString(),
      );
      printx(response.responseJson);

      if (response.statusCode == 200) {
        AdvertisementSaveResponse model = AdvertisementSaveResponse.fromJson(jsonDecode(response.responseJson));
        if (model.status == 'success') {
          adsId = model.data?.ad?.id ?? '';
          update();
          getPaymentInformation();
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
          isSubmitLoading = false;
          update();
          return;
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
        isSubmitLoading = false;
        update();
        return;
      }
    } catch (e) {
      printx(e);
    }
    isSubmitLoading = false;
    update();
  }

//info: step 2:
  List<PaymentMethod> paymentMethods = [];
  List<PaymentWindow> paymentWindow = [];
  double price = 0.0;
  Future<void> getPaymentInformation({int nextStep = 1}) async {
    paymentWindow = [];
    paymentMethods = [];
    selectedPaymentMethods = [];
    selectedPaymentWindow = PaymentWindow(minute: 'Select one', id: '-1');
    price = 0.0;
    minimumAmount.text = '';
    maximumAmount.text = '';
    update();

    try {
      ResponseModel response = await repo.getAdsCreateData(id: adsId, step: '2');
      if (response.statusCode == 200) {
        AdsPaymentInfoResponse model = AdsPaymentInfoResponse.fromJson(jsonDecode(response.responseJson));
        if (model.status == 'success') {
          price = StringConverter.formatDouble(model.data?.price ?? '', precision: 8);
          paymentMethods.addAll(model.data?.paymentMethods ?? []);
          paymentWindow.insert(0, PaymentWindow(minute: 'Select one', id: '-1'));
          paymentWindow.addAll(model.data?.paymentWindows ?? []);
          update();

          final alreadySelected = model.data?.ad?.paymentMethods ?? [];
          alreadySelected.forEach((ele) {
            selectedPaymentMethods.add(paymentMethods.firstWhere((e) => e.id == ele.paymentMethodId));
          });
          final alreadySelectedWindow = model.data?.ad?.paymentWindowId ?? '0';
          if (alreadySelectedWindow != "0" && paymentWindow.length > 1) {
            selectedPaymentWindow = paymentWindow.firstWhere((e) => e.id == alreadySelectedWindow);
          }

          selectedPriceType = (model.data?.ad?.priceType ?? AppStatus.P2P_AD_PRICE_TYPE_FIXED) == AppStatus.P2P_AD_PRICE_TYPE_FIXED ? "Fixed" : "Margin";
          minimumAmount.text = StringConverter.formatNumber(model.data?.ad?.minimumAmount ?? '0', precision: 0);
          maximumAmount.text = StringConverter.formatNumber(model.data?.ad?.maximumAmount ?? '0', precision: 0);
          paymentDetailsController.text = (model.data?.ad?.paymentDetails ?? '').toString() != "null" ? model.data?.ad?.paymentDetails ?? '' : '';
          termsController.text = (model.data?.ad?.termsOfTrade ?? '').toString() != "null" ? model.data?.ad?.termsOfTrade ?? '' : '';
          autoReplayTextController.text = (model.data?.ad?.autoReplayText ?? '').toString() != "null" ? model.data?.ad?.autoReplayText ?? '' : '';
          changeStep(nextStep);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        CustomSnackBar.error(errorList: [response.message]);
      }
    } catch (e) {
      printx(e);
    }
  }

  List<PaymentMethod> selectedPaymentMethods = [];
  void modification(PaymentMethod paymentM, bool isRemove) {
    if (isRemove) {
      selectedPaymentMethods.remove(paymentM);
    } else {
      if (!selectedPaymentMethods.contains(paymentM)) {
        selectedPaymentMethods.add(paymentM);
      }
    }
    update();
  }

  PaymentWindow selectedPaymentWindow = PaymentWindow(minute: 'Select one', id: '-1');
  void changePaymentWindow(PaymentWindow newWindow) {
    if (newWindow.id != '-1') {
      selectedPaymentWindow = newWindow;
      update();
    }
  }

  List<String> priceTypeList = ['Fixed', 'Margin'];
  String selectedPriceType = 'Fixed';

  changePriceType(String type) {
    if (type != selectedPriceType) {
      selectedPriceType = type;
      update();
    }
  }

  int margin = 100;
  TextEditingController marginController = TextEditingController(text: "100");

  changeAmount({required bool isAdd}) {
    if (isAdd) {
      margin += 1;
    } else {
      if (margin > 1) {
        margin -= 1;
      }
    }

    update();
  }

  //Long Press Counter
  Timer? incOrDecTimer;

  increaseOrDecreaseSellStopCounter({bool isIncrease = false, bool isLongPress = false}) {
    try {
      if (isLongPress == true) {
        incOrDecTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
          if (isIncrease) {
            marginController.text = (((double.tryParse(marginController.text) ?? margin) + 1).clamp(0, double.infinity)).toInt().toString();
            update();
          } else {
            marginController.text = (((double.tryParse(marginController.text) ?? margin) - 1).clamp(0, double.infinity)).toInt().toString();
            update();
          }
        });
      } else {
        if (isIncrease) {
          marginController.text = (((double.tryParse(marginController.text) ?? margin) + 1).clamp(0, double.infinity)).toInt().toString();
          update();
        } else {
          marginController.text = (((double.tryParse(marginController.text) ?? margin) - 1).clamp(0, double.infinity)).toInt().toString();
          update();
        }
      }
    } catch (e) {
      margin = 100;
    }

    update();
  }

  void stopLongPress() {
    incOrDecTimer?.cancel();
  }

  double getMarginPrice() => (price / 100 * (double.tryParse(marginController.text) ?? margin)).toPrecision(4);

  TextEditingController minimumAmount = TextEditingController();
  TextEditingController maximumAmount = TextEditingController();

  Future<void> saveStep2() async {
    if (minimumAmount.text.isEmpty || maximumAmount.text.isEmpty) {
      CustomSnackBar.error(errorList: ['Minimum & maximum amount is required']);
      return;
    }
    if (double.tryParse(minimumAmount.text) == null || double.tryParse(maximumAmount.text) == null) {
      CustomSnackBar.error(errorList: [MyStrings.invalidAmount]);
      return;
    }
    if (StringConverter.formatDouble(minimumAmount.text) >= StringConverter.formatDouble(maximumAmount.text)) {
      CustomSnackBar.error(errorList: ["Maximum amount must be getter then minimum amount"]);
      return;
    }
    isSubmitLoading = true;
    update();
    try {
      var jsonData = {
        'step': '2',
        'price_type': selectedPriceType == 'Fixed' ? AppStatus.P2P_AD_PRICE_TYPE_FIXED : AppStatus.P2P_AD_PRICE_TYPE_MARGIN,
        'price': price.toString(),
        'minimum_amount': minimumAmount.text,
        'maximum_amount': maximumAmount.text,
        'payment_window': selectedPaymentWindow.id,
      };
      // Adding payment methods with index-based keys
      for (int i = 0; i < selectedPaymentMethods.length; i++) {
        jsonData['payment_method[$i]'] = selectedPaymentMethods[i].id;
      }
      ResponseModel response = await repo.saveAdvertisementForm(jsonData, id: adsId);
      if (response.statusCode == 200) {
        AdvertisementSaveResponse model = AdvertisementSaveResponse.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          printx(response.responseJson);
          changeStep(2);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        printx(response.message);
        CustomSnackBar.error(errorList: [response.message]);
        isSubmitLoading = false;
        update();
      }
    } catch (e) {
      printx(e);
    }
    isSubmitLoading = false;
    update();
  }

  // info: step 3:
  TextEditingController paymentDetailsController = TextEditingController();
  TextEditingController termsController = TextEditingController();
  TextEditingController autoReplayTextController = TextEditingController();

  Future<void> saveStep3() async {
    isSubmitLoading = true;
    update();
    try {
      ResponseModel response = await repo.saveAdvertisementForm({
        'step': '3',
        'payment_details': paymentDetailsController.text,
        'terms_of_trade': termsController.text,
        'auto_replay_text': autoReplayTextController.text,
      }, id: adsId);
      if (response.statusCode == 200) {
        AdvertisementSaveResponse model = AdvertisementSaveResponse.fromJson(jsonDecode(response.responseJson));
        if (model.status == "success") {
          Get.back(result: true);
          CustomSnackBar.success(successList: model.message?.success ?? [MyStrings.succeed]);
        } else {
          CustomSnackBar.error(errorList: model.message?.error ?? [MyStrings.somethingWentWrong]);
        }
      } else {
        printx(response.message);
        CustomSnackBar.error(errorList: [response.message]);
        isSubmitLoading = false;
        update();
      }
    } catch (e) {
      printx(e);
    }
    isSubmitLoading = false;
    update();
  }
}
