import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../export_fastilne_user.dart';
import 'model/event_model.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: favouriteEventsList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.9, // Adjust based on height/width
        ),
        itemBuilder: (context, index) {
          return
            InkWell(
              onTap: ()=>Get.toNamed(AppRoutes.kEventDetailScreen),
              child: Container(
                width: 160,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(favouriteEventsList[index].imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  favouriteEventsList[index].startDateTime.split(' ')[0],
                                  style: getmediumStyle(
                                    color: ColorManager.kWhiteColor,
                                    fontSize: 8,
                                  ),
                                ),
                                Text(
                                  favouriteEventsList[index].startDateTime.split(' ')[1],
                                  // 'Jan',
                                  style: getmediumStyle(
                                    color: ColorManager.kWhiteColor,
                                    fontSize: 8,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                favouriteEventsList[index].eventName,
                                style: getboldStyle(
                                  color: ColorManager.kWhiteColor,
                                  fontSize: 14,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: ColorManager.kWhiteColor,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 5.0,
                                  ),
                                  child: Text(
                                    favouriteEventsList[index].paymentType,
                                    style: getboldStyle(
                                      color: ColorManager.kBlackColor,
                                      fontSize: 8,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Text(
                            favouriteEventsList[index].location,
                            style: getmediumStyle(
                              color: ColorManager.kWhiteColor,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
        },
      ),
    );
  }
}
