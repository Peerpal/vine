import 'package:get/get.dart';
import 'package:vinance/core/utils/method.dart';
import 'package:vinance/core/utils/url_container.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/services/api_service.dart';

class BinaryRepo {
  ApiClient apiClient;
  BinaryRepo() : apiClient = Get.find();

  Future<ResponseModel> getBinaryData() async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.binaryTrade}';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> getBinaryHistory(int page) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.binaryTradeHistory}?page=$page';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> orderTrade({required String pairCoinId, required String amount, required String duration, required String direction}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.binaryTradeOrder}';
    final response = apiClient.request(url, Method.postMethod, {'coin_pair_id': pairCoinId, 'amount': amount, 'duration': duration, 'direction': direction}, passHeader: true);
    return response;
  }

  Future<ResponseModel> completeTrade({required String binaryID}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.binaryTradeOrderComplete}';
    final response = apiClient.request(url, Method.postMethod, {'binary_trade_id': binaryID}, passHeader: true);
    return response;
  }
}
