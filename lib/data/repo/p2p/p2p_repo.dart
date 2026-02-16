import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/method.dart';
import 'package:vinance/core/utils/url_container.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/repo/payment_method/payment_method_repo.dart';

class P2pRepo extends ApiMethodRepo {
  @override
  Future<ResponseModel> getAllData(int page, {bool isRunning = false}) async {
    String url = '${UrlContainer.baseUrl}${isRunning ? UrlContainer.runningTrade : UrlContainer.completedTrade}?page=$page';
    ResponseModel response = await apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> submitTradeRequestData({
    required String id,
    required String type,
    required String fiatAmount,
    required String assetAmount,
    required String paymentMethod,
  }) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.tradeRequestSave}/$id';
    ResponseModel response = await apiClient.request(
        url,
        Method.postMethod,
        {
          'fiat_amount': fiatAmount,
          'asset_amount': assetAmount,
          'payment_method': paymentMethod,
          'type': type,
        },
        passHeader: true);
    return response;
  }

  Future<ResponseModel> getTradeRequestData({required String id, required String type}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.requestTrade}/$id?type=${type == AppStatus.P2P_AD_TYPE_BUY ? "sell" : "buy"}';
    ResponseModel response = await apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  @override
  Future<ResponseModel> getDetails(String id) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.tradeDetails}/$id';
    ResponseModel response = await apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> releaseTrade({required String id}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.releaseTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> paidTrade({required String id}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.paidTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> disputeTrade(String id) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.disputeTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }
  Future<ResponseModel> p2pAdviserProfile(String id) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.p2pAdviserProfile}/$id';
    ResponseModel response = await apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> feedBackTrade({
    required String id,
    required String type,
    required String comment,
  }) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.feedbackTrade}/$id';
    ResponseModel response = await apiClient.request(
        url,
        Method.postMethod,
        {
          'type': type,
          'comment': comment,
        },
        passHeader: true);
    return response;
  }

  Future<ResponseModel> deleteFeedBackTrade(String id) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.deleteFeedbackTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> cancelTrade(String id) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.cancelTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> sendMessageTrade({required String id, required String message}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.sendMessageTrade}/$id';
    ResponseModel response = await apiClient.request(url, Method.postMethod, {'message': message}, passHeader: true);
    return response;
  }
}
