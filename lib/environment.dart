// ignore_for_file: constant_identifier_names

class Environment {
/* ATTENTION Please update your desired data. */

  static const String appName = 'Vinance';
  static const String appSubTitle = 'Vinance Digital Trading Platform ';
  static const String appWebUrl = 'https://finovahub.pro';
  static const String version = '1.0.0';

  static const bool DEV_MODE = true;
  static const APP_ONBOARD = true;
  static const APP_VIBRATION = true;

  //Guest MODE
  static const bool isGuestModeEnable = true;

  //App GS Settings Auth Key
  static const String appAuthKey = "vinance*123"; //Don't touch here

  // LOGIN AND REG PART
  static String defaultPhoneCode = "1"; //don't put + here
  static String defaultCountryCode = "US";
  //Metamask Login

  static const bool enableLoginWithMetamask = true; // Set to false => to disable it.
  static const String rewonProjectID = '0c1fd708ac0c107d2b89082584075b16'; //Insert your Reown Project ID Here
  //Reown link - https://cloud.reown.com/
}
