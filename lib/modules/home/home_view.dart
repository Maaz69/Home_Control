import 'package:course_app_ui/modules/home/home_modal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import '../../utils/colors.dart';
import 'home_logic.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeLogic>(
      init: HomeLogic(),
      builder: (logic) {
      return Scaffold(
        backgroundColor: Clr.colorHomeText2,
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 50, left: 10, right: 10),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Clr.colorCardOnColor,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage(Images.profileImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hi Min Yo',
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        'Monday, 20 Jan',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  SizedBox(width: 180),
                  Row(
                    children: [
                      Icon(Icons.settings),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 10,),
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Clr.colorOnBoarding,
                borderRadius: BorderRadius.all(Radius.circular(35)),
              ),
              height: 150,
              padding: EdgeInsets.all(50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Image.asset(
                    Images.homePage1,
                    fit: BoxFit.contain,
                  ),
                  Image.asset(
                    Images.homePage2,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
            SizedBox(
                height: 50,
                child: ListView.builder(
                  itemCount: logic.categories.length,
                  padding: EdgeInsets.only(left: 20) ,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (BuildContext context, int i) {
                    final item = logic.categories[i];
                    return GestureDetector(
                      onTap: ()=>logic.onCategoryTap(item),
                      child: Container(
                        padding: EdgeInsets.only(right: 50),
                        child: Column(
                          children: [
                            Text(item.title,style: TextStyle(color: (item.isSelected??false) ? Clr.colorCardOnColor : Clr.colorHomeText, fontSize: 20),),
                            (item.isSelected??false) ?
                            CircleAvatar(radius: 4,backgroundColor: Colors.black,) : SizedBox(),
                          ],
                        ),
                      ),
                    );

                  },)
            ),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(10),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  mainAxisExtent: 210,
                  crossAxisCount: 2),
                itemCount: logic.listProducts.length,
                itemBuilder: (BuildContext context, int index) {
                  bool isSelected = logic.selectedProduct == index;
                  final item = logic.listProducts[index];
                return ProductCard(logic, index, isSelected,item: item);
                      },),
            )

          ],
        ),

      );
    },);

  }

  GestureDetector ProductCard(HomeLogic logic, int index, bool isSelected, {required Product item}) {
    return GestureDetector(
      onTap: () => logic.onProductTap(index),
      child: Container(
        padding: EdgeInsets.all(20),
        height: 200,
        decoration: BoxDecoration(
          color: isSelected ? Clr.colorCardOnColor : Clr.colorCardOffColor,
          borderRadius: BorderRadius.all(Radius.circular(25)),  // Rounded corners
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 35,
                  height: 30,
                  decoration: BoxDecoration(
                    color: isSelected ? Clr.colorHomeBulb : Clr.colorHomeText3,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Image.asset(
                      item.icon,
                      fit: BoxFit.cover,
                      width: 18,
                      height: 18,
                    ),
                  ),
                ),
                SizedBox(width: 15),
                Spacer(),
                if (isSelected)
                  Icon(
                    Icons.star,
                    size: 24,
                    color: Clr.colorHomeBulb,
                  ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              item.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Clr.colorHomeText2 : Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Text(
              item.subTitle,
              style: TextStyle(fontSize: 14, color: Clr.colorHomeText3),
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.switchOn ? 'On' : 'Off',
                  style: TextStyle(
                    fontSize: 16,
                    color: isSelected ? Clr.colorHomeText2 : Clr.colorHomeText3,  // 'Off' text visible when not selected
                  ),
                ),
                Switch(
                  value: item.switchOn,
                  onChanged: (value) {
                    item.switchOn = value;
                    logic.update();
                  },
                  activeColor: Clr.colorHomeText2,
                  activeTrackColor: Clr.colorHomeBulb,
                  inactiveThumbColor: Clr.colorHomeText2,
                  inactiveTrackColor: Clr.colorOnBoardingTitle3,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
