import 'package:flutter/material.dart';

import '../../../models/employee_model.dart';
import '../../../utils/colors.dart';
import '../../../utils/images.dart';
import '../../../utils/string_config.dart';
import '../../../widgets/common_widgets.dart';

class EmployeeCard extends StatelessWidget {
  final EmployeeModel employees;
  const EmployeeCard({required this.employees, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          top: 5,
          bottom: 5,
          left: 5
      ),
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: employees.isActive ? Colors.blue : MyColors.lightBlack,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        decoration: BoxDecoration(
          color: MyColors.lightBlack,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(5),
            bottomRight: Radius.circular(5),
            bottomLeft: Radius.circular(5),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Image.asset(AppImages.employee),
            ),
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: employees.name,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                  MyText(
                    text: employees.designation,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),

                  SizedBox(height: 5,),
                  MyText(
                    text: '${StringConfig.joinedAt} ${employees.joiningDate}',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 2,),
                  MyText(
                    text: '${employees.city}, ${employees.state}, ${employees.country}',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 5,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                    decoration: BoxDecoration(
                      color: employees.status == 1 ? MyColors.darkGreen : MyColors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(text: employees.status == 1 ? StringConfig.active : StringConfig.inActive, fontWeight: FontWeight.w600, fontSize: 10,),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}