import 'package:animated_digit/animated_digit.dart';
import 'package:easycalc/dashboard/controllers.dart/dashboard_controller.dart';
import 'package:easycalc/dashboard/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SimpleCalc extends StatelessWidget {
  SimpleCalc({super.key});
  final DashboardController controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "EasyCalc",
          style: TextStyle(
              fontSize: 30,
              color: Colors.grey.shade200,
              fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
      ),

      //AppBar
      backgroundColor: Colors.black12,
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 1,
            child: Obx(
              () => Container(
                height: 60.h,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.all(20),
                        alignment: Alignment.centerRight,
                        child: SingleChildScrollView(
                          child: Text(
                            controller.userInput.value,
                            style: TextStyle(
                                fontSize: 30,
                                color: Colors.white,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(15),
                        alignment: Alignment.centerRight,
                        child: AnimatedDigitWidget(
                          value: double.tryParse(controller.answer.value),
                          textStyle: TextStyle(
                              fontSize: 50,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    ]),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.buttons.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4),
                  itemBuilder: (BuildContext context, int index) {
                    if (index == 0) {
                      return MyButton(
                        buttontapped: () {
                          controller.userInput.value = '';
                          controller.answer.value = '0';
                        },
                        buttonText: controller.buttons[index],
                        color: Color(0xff222831),
                        textColor: Colors.white,
                      );
                    } else if (index == 1) {
                      return MyButton(
                        buttontapped: () {
                          if (controller.userInput.value != "") {
                            if (controller.userInput.value.endsWith(" ")) {
                              controller.userInput.value =
                                  controller.userInput.value.substring(
                                      0, controller.userInput.value.length - 3);
                            } else {
                              controller.userInput.value =
                                  controller.userInput.value.substring(
                                      0, controller.userInput.value.length - 1);
                            }
                          } else {
                            controller.userInput.value = "";
                          }
                        },
                        buttonText: controller.buttons[index],
                        color: Color(0xff222831),
                        textColor: Colors.white,
                      );
                    } else if (index == 2) {
                      return MyButton(
                        buttontapped: () {
                          controller.userInput.value +=
                              controller.buttons[index];
                        },
                        buttonText: controller.buttons[index],
                        color: Color(0xff222831),
                        textColor: Colors.white,
                      );
                    } else if (index == 19) {
                      return MyButton(
                        buttontapped: () {
                          controller.equalPressed();
                        },
                        buttonText: controller.buttons[index],
                        color: Colors.orange.shade700,
                        textColor: Colors.white,
                      );
                    } else {
                      return MyButton(
                        buttontapped: () {
                          controller.userInput.value +=
                              controller.buttons[index];
                        },
                        buttonText: controller.buttons[index],
                        color: index == 3 ||
                                index == 7 ||
                                index == 11 ||
                                index == 15
                            ? Color(0xff222831)
                            : Color(0xff393E46),
                        textColor: index == 3 ||
                                index == 7 ||
                                index == 11 ||
                                index == 15
                            ? Colors.white
                            : Colors.black,
                      );
                    }
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
