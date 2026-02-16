import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_data.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/advertisement/all_advertisement_list.dart';
import 'package:vinance/data/model/country_model/country_model.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class AllAdvertisementController extends GetxController {
  AdvertisementRepo repo;
  AllAdvertisementController() : repo = Get.find();

  int page = 0;
  TextEditingController amountController =TextEditingController();
  List<AdvertisementModel> advertisements = [];
  List<CoinModel> coins = [];
  List<Countries> countries = [];
  List<PaymentMethodPaymentMethod> paymentMethod = [];
  List<CoinModel> currencies = [];

  bool isLoading = true;
  void initialData() {
    page = 0;
    advertisements = [];
    isLoading = true;
    selectedType = AppStatus.P2P_AD_TYPE_BUY;
    selectedCoin;
    selectedCountry;
    paymentMethod = [];
    currencies = [];
    update();
    getAdvertisementHistory();
  }

  void getAdvertisementHistory({bool shouldLoading = true, int? p}) async {
    page = page + 1;
    if (page == 1) {
      advertisements = [];
      countries = [];
      coins = [];
      paymentMethod = [];
      currencies = [];
    }
    isLoading = shouldLoading;
    update();
    try {
      print(selectedCoin?.symbol);
      ResponseModel responseModel = await repo.geAllAdvertisement(amount: amountController.text,
        type: selectedType == AppStatus.P2P_AD_TYPE_BUY ? "buy" : 'sell',
        coin: selectedCoin?.id == "-1" ? "" : selectedCoin?.symbol ?? '',
        region: selectedCountry?.dialCode == "-1" ? "" : selectedCountry?.countryCode ?? '',
        currency: selectedCurrency?.id == "-1" ? "" : selectedCurrency?.symbol ?? "",
        paymentMethod: selectedPaymentMethod?.id == "-1" ? "" : selectedPaymentMethod?.slug ?? "",
      );
      if (responseModel.statusCode == 200) {
        AllAdvertisementResponseModel model = AllAdvertisementResponseModel.fromJson(jsonDecode(responseModel.responseJson));
        if (model.status == 'success') {
          if (page == 1) {
            coins = model.data?.coins ?? [];
            countries = model.data?.countries ?? [];
            paymentMethod = model.data?.paymentMethods ?? [];
            currencies = model.data?.currencies ?? [];

            paymentMethod.insert(0, PaymentMethodPaymentMethod(id: "-1", name: "Select One"));
            coins.insert(0, CoinModel(id: "-1", symbol: "Select One"));
            countries.insert(0, Countries(dialCode: "-1", country: "Select One"));
            currencies.insert(0, CoinModel(id: "-1", symbol: "Select One"));
          }
          advertisements.addAll(model.data?.ads ?? []);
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

  String selectedType = AppStatus.P2P_AD_TYPE_BUY;
  void changeAdsType(String type) {
    selectedType = type;
    advertisements = [];
    update();
    getAdvertisementHistory();
  }

  void filterAdsData() {
    advertisements = [];
    update();
    getAdvertisementHistory(shouldLoading: true);
  }

  CoinModel? selectedCurrency;
  CoinModel? selectedCoin;
  selectCoin(CoinModel coin, {bool isCurrency = false}) {
    // if (coin.id != "-1") {
    if (isCurrency) {
      selectedCurrency = coin;
    } else {
      selectedCoin = coin;
    }
    selectedPaymentMethod = null;
    update();
    // }
  }

  PaymentMethodPaymentMethod? selectedPaymentMethod;
  selectPaymentMethod(PaymentMethodPaymentMethod method) {
    selectedPaymentMethod = method;
    update();
  }

  Countries? selectedCountry;
  selectCountry(Countries country) {
    // if (country.dialCode != "-1") {
    selectedCountry = country;
    update();
    // }
  }

  clearFilter() {
    selectedCoin = null;
    selectedCountry = null;
    selectedCurrency = null;
    selectedPaymentMethod = null;
    amountController.clear();
    update();
  }
}
