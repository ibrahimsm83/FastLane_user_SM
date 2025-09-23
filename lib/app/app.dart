import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../core/export_core.dart';
import '../presentation/resources/color_manager.dart';
import '../presentation/resources/router_go_manager.dart';
import '../presentation/resources/routes/app_pages.dart';
import '../presentation/resources/routes/app_routes.dart';

class MyApp extends StatefulWidget {
  //const MyApp({Key? key}) : super(key: key); //default constractor

//Private named constractor
  MyApp._internal();

//Single Instance--Singleton
  static final MyApp instance = MyApp._internal();

//factory for the class instance
  factory MyApp() => instance;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
   // Get.put(NetworkManagers());
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    //Set the fit size (Find your UI design, look at the dimensions of the device screen and fill it in,unit in dp)
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Fast Lane-Admin',
            builder: EasyLoading.init(),
            theme: ThemeData(
              primarySwatch: Colors.orange,
              scaffoldBackgroundColor: Colors.grey.shade100,
            ),
            //initialRoute: AppRoutes.dashboard,
            initialBinding: BindingsBuilder(() {
              Get.put(NetworkManagers());
            }),
            initialRoute: AppRoutes.splash,
            getPages: AppPages.routes,
            unknownRoute: GetPage(name: '/page-not-found', page: ()=> const Scaffold(body: Center(child: Text("Page Not Found"),),)),
            //home: LoginPage(),
          );
        });
  }

  MaterialColor myappColor = const MaterialColor(
    0xffF2DC6C,
    <int, Color>{
      50: Color(0xffF2DC6C), //10%
      100: Color(0xffF2DC6C), //20%
      200: Color(0xffF2DC6C), //30%
      300: Color(0xffF2DC6C), //40%
      400: Color(0xffF2DC6C), //50%
      500: Color(0xffF2DC6C), //60%
      600: Color(0xffF2DC6C), //70%
      700: Color(0xffF2DC6C), //80%
      800: Color(0xffF2DC6C), //90%
      900: Color(0xffF2DC6C), //100%
    },
  );
}
