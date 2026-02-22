import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/string_config.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.primaryColor,
      body: Center(
        child: Text(StringConfig.pageNotFound, style: TextStyle(fontSize: 20),),
      ),
    );
  }
}
