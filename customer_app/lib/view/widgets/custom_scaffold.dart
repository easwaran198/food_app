// import 'package:chinnaas_customer/styles/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:handyman_rider/resources/app_colors.dart';
//
// import '../../app.dart';
// import '../../network_manager.dart';
//
// class CustomScaffold extends StatefulWidget {
//   final Widget? body;
//   final Widget? appBar;
//   final Widget? action;
//   final String? title;
//   final Function? customAppBarFunction;
//   final bool isShowAppBar;
//   final bool isBackButtonNeeded;
//   final String appBarContent;
//   final bool resizeToAvoidBottomInset;
//   final Color? backgroundColor;
//   final ValueChanged<Map<String, dynamic>>? onChanged;
//   final Widget? floatingActionButton;
//   final Widget? bottomNavigationBar;
//   final Color? appBarBGColor;
//
//   const CustomScaffold(
//       {Key? key,
//         this.appBar,
//         this.title,
//         this.action,
//         this.body,
//         this.customAppBarFunction,
//         this.isShowAppBar = false,
//         this.appBarContent = "",
//         this.onChanged,
//         this.resizeToAvoidBottomInset = false,
//         this.backgroundColor,
//         this.isBackButtonNeeded = true,
//         this.floatingActionButton,
//         this.bottomNavigationBar,
//         this.appBarBGColor = AppColors.white})
//       : super(key: key);
//
//   @override
//   State<StatefulWidget> createState() {
//     return CustomScaffoldState();
//   }
// }
//
// class CustomScaffoldState extends State<CustomScaffold> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   BuildContext? scaffoldContext;
//   Map<String, dynamic> returnMap = {};
//
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.white,
//       child: SafeArea(
//         top: true,
//         child: WillPopScope(
//           onWillPop: () async {
//             if (widget.customAppBarFunction != null) {
//               widget.customAppBarFunction!();
//             } else {
//               Get.back();
//             }
//             return true;
//           },
//           child: Scaffold(
//             key: _scaffoldKey,
//             bottomNavigationBar: widget.bottomNavigationBar,
//             appBar:
//             widget.isShowAppBar
//                 ? MyApp().showAppbar(context, widget.appBar, widget.appBarBGColor,
//                 widget.customAppBarFunction, widget.title, widget.action, widget.isBackButtonNeeded)
//                 : const PreferredSize(
//               preferredSize: Size(0, 0),
//               child: SizedBox(
//                 height: 0,
//                 width: 0,
//               ),
//             ),
//             resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
//             backgroundColor: widget.backgroundColor ?? AppColors.white,
//             body: Builder(
//               builder: (BuildContext ctx) {
//                 scaffoldContext = ctx;
//                 _publishSelection("scaffoldcontext", scaffoldContext,
//                     "scaffoldkey", _scaffoldKey);
//                 return SafeArea(
//                   child: Stack(
//                     children: <Widget>[
//                       widget.body!,
//                     ],
//                   ),
//                 );
//               },
//             ),
//             floatingActionButton: widget.floatingActionButton ?? Container(),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _publishSelection(
//       String key, dynamic value, String key1, dynamic value1) {
//     returnMap[key] = value;
//     returnMap[key1] = value1;
//
//     if (widget.onChanged != null) {
//       widget.onChanged!(returnMap);
//     }
//   }
// }
