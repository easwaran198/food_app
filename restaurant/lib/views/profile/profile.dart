import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restuarant/bindings/main_binding.dart';
import 'package:restuarant/controller/itemController.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:get/get.dart';
import 'package:restuarant/views/authentication/auth.dart';
import 'package:restuarant/views/profile/profile_controller.dart';


class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  ProfileState createState() => ProfileState();
}

class ProfileState extends State<Profile> implements HomeNavigator{

  final controller = Get.find<ProfileController>();

  @override
  void initState() {
    controller.navigator = this;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text("Store Profile"),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Divider(height: 1, color: AppColors.borderColor),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout_rounded, color: AppColors.errorColor),
              tooltip: "Log out",
              onPressed: () {
                RestaurantDemoData.isDemoMode = false;
                controller.appPreference.removePreference();
                Get.offAll(
                  () => const Auth(),
                  transition: Transition.rightToLeft,
                  binding: MainBinding(),
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: controller.isLoading.value ? Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor
            ),
          )
           : Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
             child: SingleChildScrollView(
               child: Container(
                 margin: EdgeInsetsDirectional.only(bottom: 120),
                 child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              "Name",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                controller: controller.nameController,
                                decoration: InputDecoration(hintText: "Enter Name"),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Phone No",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                controller: controller.phoneNumberController,
                                decoration:
                                    InputDecoration(
                                      prefixText: "+91 ",
                                        // label: Text("Enter Phone No")
                                    ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Email Id",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                  controller: controller.emailController,
                                decoration:
                                    InputDecoration(
                                        hintText: "enter_email_id".tr
                                    ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          /*ListTile(
                            title: Text(
                              "Location",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                  controller: controller.locationController,
                                decoration:
                                    InputDecoration(hintText: "Enter Location"),
                              ),
                            ),
                          ),*/
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "GST No",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                  controller: controller.gstController,
                                decoration:
                                    InputDecoration(hintText: "Enter GST No"),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Username",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                enabled: false,
                                  controller: controller.userNameController,
                                decoration:
                                    InputDecoration(hintText: "Enter Username"),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Password",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: Obx(() => TextField(
                                controller: controller.passwordController,
                                obscureText: controller.isPasswordVisible.value ? true : false,
                                decoration: InputDecoration(
                                  hintText:"Enter password",
                                  suffixIcon: InkWell(
                                    onTap: (){
                                      if(controller.isPasswordVisible.value){
                                        controller.isPasswordVisible.value = false;
                                      }else{
                                        controller.isPasswordVisible.value = true;
                                      }
                                    },
                                    child: Container(
                                        child:  controller.isPasswordVisible.value ? Icon(Icons.visibility)
                                            : Icon(Icons.visibility_off,)
                                    ),
                                  ),
                                ),
                              )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Confirm Password",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: Obx(() => TextField(
                                obscureText: controller.isConfirmVisible.value ? true : false,
                                  controller: controller.confirmPasswordController,
                                decoration: InputDecoration(
                                    suffixIcon: InkWell(
                                      onTap: (){
                                        if(controller.isConfirmVisible.value){
                                          controller.isConfirmVisible.value = false;
                                        }else{
                                          controller.isConfirmVisible.value = true;
                                        }
                                      },
                                      child: Container(
                                          child:  controller.isConfirmVisible.value ? Icon(Icons.visibility)
                                              : Icon(Icons.visibility_off,)
                                      ),
                                    ),
                                    hintText: "Enter confirm password"),
                              )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          ListTile(
                            title: Text(
                              "Package Charge",
                              style:
                                  TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: Obx(() => Switch(
                                    value: controller.isPackageCharge.value,
                                    onChanged: (value) {
                                      print(value);
                                      controller.isPackageCharge.value = !controller.isPackageCharge.value;
                                      controller.appPreference.packageCharge = controller.isPackageCharge.value;
                                      if(value == false){
                                        controller.eligibleOrderController.text = "0";
                                        controller.packageChargeController.text = "0";
                                        controller.appPreference.packageChargeValue = "0";
                                        controller.appPreference.eligibleOrderValue = "0";
                                      }
                                    }))
                          ),
                          Obx(() => ListTile(
                            title: Text(
                              "Package Charge",
                              style:
                              TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                keyboardType: TextInputType.number,
                                enabled: controller.isPackageCharge.value,
                                controller: controller.packageChargeController,
                                onChanged: (value){
                                  controller.appPreference.packageChargeValue = value;
                                },
                                decoration: InputDecoration(hintText: "Enter Package Charge"),
                              ),
                            ),
                          ),),
                          Obx(() => ListTile(
                            title: Text(
                              "Eligible Order Price",
                              style:
                              TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                            ),
                            trailing: SizedBox(
                              width: 180,
                              child: TextField(
                                onChanged: (value){
                                  controller.appPreference.eligibleOrderValue = value;
                                },
                                keyboardType: TextInputType.number,
                                enabled: controller.isPackageCharge.value,
                                controller: controller.eligibleOrderController,
                                decoration: InputDecoration(hintText: "Enter Eligible Order Price"),
                              ),
                            ),
                          ),),
                        ],
                      ),
                    ),

                    // ListTile(
                    //   title: Text(
                    //     "Logo",
                    //     style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                    //   ),
                    // ),
                    // ListTile(
                    //   title: Text(
                    //     "Banner",
                    //     style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                    //   ),
                    // ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Obx(() => controller.isSessionAdded.value.length == 0 ?
                          CircularProgressIndicator(color: Colors.white)
                          : DataTable(
                        dividerThickness: 0,
                        columnSpacing: 28.0,
                        horizontalMargin: 0.0,
                        checkboxHorizontalMargin: 0.0,
                        columns: const <DataColumn>[
                          DataColumn(
                            label: Text(
                              '',
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Session',
                            ),
                          ),
                          DataColumn(
                              label: Text(
                                'From',
                              ),
                              numeric: true),
                          DataColumn(
                              label: Text(
                                'To',
                              ),
                              numeric: true),
                        ],
                        rows: <DataRow>[
                          DataRow(
                            cells: <DataCell>[
                              DataCell(
                                  Obx(() =>Checkbox(
                                        value: controller.isSessionAdded.value[0],
                                        onChanged: (bool? value) {
                                          controller.isSessionAdded.value.removeAt(0);
                                          controller.isSessionAdded.value.insert(0,value);
                                          controller.breakfastFromController.text = "";
                                          controller.breakfastToController.text = "";
                                          controller.isSessionAdded.refresh();
                                        },
                                      ))),
                              DataCell(Text('Breakfast')),
                              // controller.isSessionAdded?.value[0] ?
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.breakfastFromController,
                                    readOnly: true,
                                    enabled: controller.isSessionAdded.value[0],
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.breakfastFromController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ) ,
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                      controller: controller.breakfastToController,
                                      enabled: controller.isSessionAdded.value[0],
                                      readOnly: true,
                                      onTap: () {
                                        Future<TimeOfDay?> selectedTime = showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay.now());
                                        selectedTime.then((value) => controller.breakfastToController.text = formatTimeOfDay(value!));
                                      }),
                                ),
                              ),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(
                                Obx(() => Checkbox(
                                        value: controller.isSessionAdded.value[1],
                                        onChanged: (bool? value) {
                                          controller.isSessionAdded.value.removeAt(1);
                                          controller.isSessionAdded.value.insert(1,value);
                                          controller.lunchFromController.text = "";
                                          controller.lunchToController.text = "";
                                          controller.isSessionAdded.refresh();
                                        },
                                      ))
                              ),
                              DataCell(Text('Lunch')),
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.lunchFromController,
                                    readOnly: true,
                                    enabled: controller.isSessionAdded.value[1],
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.lunchFromController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.lunchToController,
                                    readOnly: true,
                                    enabled: controller.isSessionAdded.value[1],
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.lunchToController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ),
                            ],
                          ) ,
                          DataRow(
                            cells: <DataCell>[
                              DataCell(
                                Obx(() =>Checkbox(
                                        value: controller.isSessionAdded.value[2],
                                        onChanged: (bool? value) {
                                          controller.isSessionAdded.value.removeAt(2);
                                          controller.isSessionAdded.value.insert(2,value);
                                          controller.snacksFromController.text = "";
                                          controller.snacksToController.text = "";
                                          controller.isSessionAdded.refresh();
                                        },
                                      ))),
                              DataCell(Text('Evening\nSnacks')),
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    readOnly: true,
                                    enabled: controller.isSessionAdded.value[2],
                                    controller: controller.snacksFromController,
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.snacksFromController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.snacksToController,
                                    enabled: controller.isSessionAdded.value[2],
                                    readOnly: true,
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.snacksToController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(
                                Obx(() =>Checkbox(
                                        value: controller.isSessionAdded.value[3],
                                        onChanged: (bool? value) {
                                          print("Value $value");
                                          controller.isSessionAdded.value.removeAt(3);
                                          controller.isSessionAdded.value.insert(3,value);
                                          controller.dinnerFromController.text = "";
                                          controller.dinnerToController.text = "";
                                          controller.isSessionAdded.refresh();
                                        },
                                      ))),
                              DataCell(Text('Dinner')),
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.dinnerFromController,
                                    enabled: controller.isSessionAdded.value[3],
                                    readOnly: true,
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.dinnerFromController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ) ,
                              DataCell(
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: controller.dinnerToController,
                                    readOnly: true,
                                    enabled: controller.isSessionAdded.value[3],
                                    onTap: () {
                                      Future<TimeOfDay?> selectedTime = showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now());
                                      selectedTime.then((value) => controller.dinnerToController.text = formatTimeOfDay(value!));
                                    },
                                    decoration: InputDecoration(),
                                  ),
                                ),
                              ) ,
                            ],
                          ),
                        ],
                      )),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 0),
                      child: ListTile(
                          title: Text(
                            "Store Status",
                            style:
                            TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                          ),
                          trailing: Obx(() => Switch(
                              value: controller.storeStatus.value,
                              onChanged: (value) {
                                print(value);
                                controller.storeStatus.value = !controller.storeStatus.value;
                                controller.appPreference.storeStatus = controller.storeStatus.value;
                              }))
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                  ],
          ),
               ),
             ),
           ),
        ),
        bottomNavigationBar: Obx(() =>
            ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white),
            onPressed: () {
              controller.checkNetwork(context, controller.vaildateProfileInputs);
            },
            child: controller.isLoading.value? CircularProgressIndicator(color: Colors.white)
            : Text(
              "Update profile".toUpperCase(),
            ))),
      ),
    );
  }

  String formatTimeOfDay(TimeOfDay tod) {
    final now = new DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
    final format = DateFormat.jm();  //"6:00 AM"
    return format.format(dt);
  }

  @override
  navigateScreen(HomeScreens screen, String param) {
    if(screen == HomeScreens.goBack){
      Get.back();
    }
  }
}
