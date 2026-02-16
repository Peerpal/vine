import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/method.dart';
import 'package:vinance/core/utils/url_container.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/services/api_service.dart';

class AdvertisementRepo {
  ApiClient apiClient = Get.find();
  Future<ResponseModel> geAllAdvertisement({
    required String type,
    String? coin = 'all',
    String? currency = 'all',
    String? region = 'all',
    String? paymentMethod = 'all',
    String? amount = '',
  }) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementList}?amount=$amount&type=$type&coin=$coin&currency=$currency&payment_method=$paymentMethod&region=$region';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> getAdvertisementsHistory(int page) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementHistory}?page=$page';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> getAdvertisementCreateData({String? adsId}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementCreate}/$adsId';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> getAdsCreateData({required String id, required String step}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementCreate}/$id?step=$step';
    final response = apiClient.request(url, Method.getMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> advertisementStatusChange({required String id}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementStatusChange}/$id';
    final response = apiClient.request(url, Method.postMethod, {}, passHeader: true);
    return response;
  }

  Future<ResponseModel> saveAdvertisementForm(Map<String, dynamic> data, {String? id = ''}) async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.advertisementSave}${id != '' ? '/$id' : ''}';
    ResponseModel response = await apiClient.request(url, Method.postMethod, data, passHeader: true);
    printx(response.statusCode);
    return response;
  }
}
