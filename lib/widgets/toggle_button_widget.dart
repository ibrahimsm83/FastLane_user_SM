import 'package:flutter/material.dart';
import '../presentation/resources/index_manager.dart';

class ToggleButtonList extends StatelessWidget {
  final int? selected;
  final Function? callback;
  final List? categories;

  const ToggleButtonList(
      {super.key, this.selected, this.callback, this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories!.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => callback!(index),
              child: Container(
                margin: EdgeInsets.only(
                    left: index == AppMargin.m0 ? AppMargin.m5 : AppMargin.m0,
                    right: AppMargin.m5,
                    top: AppMargin.m15,
                    bottom: AppMargin.m8),
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p18),
                decoration: BoxDecoration(
                  gradient:  selected == index ?LinearGradient(
                    colors: [ColorManager.secondary, ColorManager.primaryDark], // Static gradient
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ):null,
                    borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: ColorManager.primary),
                ),
                child: Center(
                  child: Text(categories![index],
                      style: getmediumStyle(
                        fontSize: AppSize.s12,
                        color: selected == index
                            ? ColorManager.kBlackColor
                            : ColorManager.kWhiteColor,
                      )),
                ),
              ),
            );
          }),
    );
  }
}
