import 'package:get/get.dart';

import '../../utils/assets.dart';
import 'home_modal.dart';

class HomeLogic extends GetxController {
  List<CategoryModal> categories = [
    CategoryModal(title: 'Living Room',),
    CategoryModal(title: 'Bedroom',),
    CategoryModal(title: ' Kitchen',),
   ];

  List<Product> listProducts = [
    Product(title: 'Lighting', icon: Images.bulbIcon, subTitle: '4 Lamps', switchOn: false),
    Product(title: 'Samsung Smart TV', icon: Images.tvIcon, subTitle: '2 Devices', switchOn: false),
    Product(title: 'LG Air Conditionar', icon: Images.acIcon, subTitle: '1 Device', switchOn: false),
    Product(title: 'Hk Studio', icon: Images.speakerIcon, subTitle: '2 Devices', switchOn: false),
  ];


  void onCategoryTap(CategoryModal cat) {
    cat.isSelected = !(cat.isSelected??false);
    update();
  }

  int selectedProduct = 0;

  void onProductTap(int index) {
    selectedProduct = index;
    update();
  }
}

class CategoryModal {
  String title;
  bool? isSelected;

  CategoryModal({required this.title,this.isSelected = false});
}