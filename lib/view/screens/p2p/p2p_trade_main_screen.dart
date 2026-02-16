import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/view/screens/advertisement/all_p2p_advertisement_screen.dart';
import 'package:vinance/view/screens/advertisement/history/my_advertisement_history_screen.dart';
import 'package:vinance/view/screens/dashboard/widgets/nav_bar_item_widget.dart';
import 'package:vinance/view/screens/p2p/p2p_my_profile_screen.dart';
import 'package:vinance/view/screens/p2p/p2p_orders_history_screen.dart';

import '../../../core/utils/dimensions.dart';
import '../../../core/utils/my_color.dart';
import '../../../core/utils/my_icons.dart';
import '../../../core/utils/my_strings.dart';
import '../../components/will_pop_widget.dart';

class P2pTradeMainScreen extends StatefulWidget {
  const P2pTradeMainScreen({super.key});

  @override
  State<P2pTradeMainScreen> createState() => _P2pTradeMainScreenState();
}

class _P2pTradeMainScreenState extends State<P2pTradeMainScreen> {
  late GlobalKey<ScaffoldState> _dashBoardScaffoldKey;
  late List<Widget> _widgets;
  int _selectedBottomNavIndex = 0; // Local state variable for selected index

  @override
  void initState() {
    super.initState();
    _dashBoardScaffoldKey = GlobalKey<ScaffoldState>();

    _widgets = <Widget>[
      const AllP2PAdvertisementScreen(),
      const P2POrdersHistoryScreen(),
      const MyAdvertisementHistoryScreen(),
      const P2PMyProfileScreen(),
    ];
  }

  void _changeSelectedIndex(int index) {
    setState(() {
      _selectedBottomNavIndex = index;
    });
    MyUtils.vibrationOn();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      key: _dashBoardScaffoldKey,
      extendBody: true,
      body: _widgets[_selectedBottomNavIndex],
      bottomNavigationBar: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(vertical: Dimensions.space10, horizontal: 0),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: MyColor.getScreenBgColor(),
            boxShadow: [
              BoxShadow(
                color: MyColor.getPrimaryColor().withAlpha(51), // Fixed alpha assignment
                offset: const Offset(0, -4),
                blurRadius: 5,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              NavBarItem(
                label: MyStrings.p2pTrade.tr,
                imagePath: MyIcons.buySell,
                index: 0,
                isSelected: _selectedBottomNavIndex == 0,
                press: () => _changeSelectedIndex(0),
              ),
              NavBarItem(
                label: MyStrings.orders.tr,
                imagePath: MyIcons.historyIcon,
                index: 1,
                isSelected: _selectedBottomNavIndex == 1,
                press: () => _changeSelectedIndex(1),
              ),
              NavBarItem(
                label: MyStrings.ads.tr,
                imagePath: MyIcons.advertisement,
                index: 1,
                isSelected: _selectedBottomNavIndex == 2,
                press: () => _changeSelectedIndex(2),
              ),
              NavBarItem(
                label: MyStrings.profile.tr,
                imagePath: MyIcons.navProfile,
                index: 1,
                isSelected: _selectedBottomNavIndex == 3,
                press: () => _changeSelectedIndex(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
