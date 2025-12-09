import 'package:flutter/material.dart';
import 'package:task_2/Utils/Fonts.dart';
import '../../Controller/productContorller.dart';
import 'Color.dart';

AppBar searchAppBar(ProductController controller) {
  return AppBar(
    backgroundColor: primaryColor,
    leading: BackButton(onPressed: controller.toggleSearch, color: white),
    title: TextFormField(
      controller: controller.searchController,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),

        hintText: "Search product...",
        hintStyle: TextStyle(
          fontFamily: primaryTextFont,
          color: Colors.white60,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      ),
      onChanged: controller.filterProduct,
    ),
  );
}
