import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import '../../utils/colors.dart';
import '../home/home_view.dart';
import 'landing_logic.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LandingLogic>(
      init: LandingLogic(),
      builder: (logic) {
        print('called');
        var list = [
          HomeView(),
          Container(child: Text('Add Button'),),
          Container(child: Text('Chart'),),

        ];
        return Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: logic.currentPage,
            backgroundColor: Clr.colorHomeText2,
            selectedItemColor: Colors.black,
            onTap: logic.onChange,
            items: <BottomNavigationBarItem>[
              buildBottomNavigationBarItem(icon: Images.homeIcon, isSelected: logic.currentPage == 0,),
              buildBottomNavigationBarItem(icon: Images.addButtonIcon,isSelected: logic.currentPage == 1 ),
              buildBottomNavigationBarItem(icon: Images.chartIcon,isSelected: logic.currentPage == 2),
            ],
          ),
          body: SafeArea(child: list[logic.currentPage]),
        );
      },
    );
  }

  BottomNavigationBarItem buildBottomNavigationBarItem({required String icon,required bool isSelected}) {
    return BottomNavigationBarItem(
        icon: Image.asset(icon,width: 24,height: 24,fit: BoxFit.scaleDown,color: isSelected ? Clr.colorCardOnColor : Clr.colorHomeText4,),
        label: 'home',
    );
  }
}
