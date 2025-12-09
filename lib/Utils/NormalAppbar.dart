import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_2/Utils/Fonts.dart';
import '../../Controller/productContorller.dart';
import 'Color.dart';

AppBar normalAppBar(ProductController controller) {
  return AppBar(
    backgroundColor: primaryColor,
    title: Text("Product Screen", style: TextStyle(color: white, fontFamily: primaryTextFont),),
    centerTitle: true,
    actions: [
      IconButton(
        onPressed: controller.toggleSearch,
        icon: Icon(Icons.search, color: white,),
      ),
    ],
  );
}
