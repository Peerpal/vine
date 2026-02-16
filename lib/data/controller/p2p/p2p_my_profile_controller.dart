import 'package:get/get.dart';
import 'package:vinance/core/helper/shared_preference_helper.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/global/response_model/response_model.dart';
import 'package:vinance/data/model/p2p/p2p_trade_profile_details_response_model.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class P2pMyProfileController extends GetxController {
  P2pRepo repo;
  P2pMyProfileController() : repo = Get.find();

  String userId = "-1";
  bool isLoading = true;
  P2PAdvertiserProfileData p2pAdvertiserProfileData = P2PAdvertiserProfileData();

  Future<void> loadProfileDetails({bool shouldLoading = false, String? userProfileID}) async {
    userId = userProfileID ?? repo.apiClient.getUserID();
    isLoading = shouldLoading;
    update();
    try {
      ResponseModel responseModel = await repo.p2pAdviserProfile(userId);
      if (responseModel.statusCode == 200) {
        final p2PAdvertiserProfileResponseModel = p2PAdvertiserProfileResponseModelFromJson(responseModel.responseJson);
        if (p2PAdvertiserProfileResponseModel.status == "success") {
          // Update your UI with the data from the responseModel
          if (p2PAdvertiserProfileResponseModel.data != null) {
            p2pAdvertiserProfileData = p2PAdvertiserProfileResponseModel.data!;
          }

          update();
        } else {
          CustomSnackBar.error(errorList: p2PAdvertiserProfileResponseModel.message?.error ?? [MyStrings.somethingWentWrong]);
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

  bool showMoreWidget = false;

  changeShowMoreWidgetState() async {
    showMoreWidget = !showMoreWidget;
    update();
  }
}
