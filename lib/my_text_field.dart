import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyTextField {
  static Widget textFieldForm(
    String description,
    double widthContainer,
    TextEditingController myController, {
    FocusNode? myNode,
    TextInputType? keyboard,
    Color? hintColor,
    Color? textColor,
    required BuildContext context,
  }) {
    return Container(
      height: 50.h,
      width: widthContainer,
      decoration: BoxDecoration(
        color: Provider.of<ThemeProvider>(context).containerColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Center(
          child: TextField(
            focusNode: myNode,
            controller: myController,
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              labelText: description,
              labelStyle: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: hintColor,
              ),
            ),
            keyboardType: keyboard ?? TextInputType.text,

            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: textColor,
            ),

            onChanged: (text) {
              // Additional functionality can be added here
            },
          ),
        ),
      ),
    );
  }

  static Widget textFieldIcon(
    String description,
    double widthContainer,
    TextEditingController myController,
    Widget icon, {
    FocusNode? myNode,
    TextInputType? keyboard,
    void Function(String)? onChange,
    Color? hintColor,
    Color? textColor,
    bool? isTime,
    required BuildContext context,
  }) {
    return Container(
      height: 50.h,
      width: widthContainer,
      decoration: BoxDecoration(
        color: Provider.of<ThemeProvider>(context).containerColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                focusNode: myNode,
                controller: myController,
                inputFormatters:
                    (isTime ?? false)
                        ? [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^(?:[01]?\d|2[0-3])(?::(?:[0-5]\d?)?)?$'),
                          ),
                        ]
                        : null,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  labelText: description,
                  labelStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: hintColor,
                  ),
                ),
                keyboardType: keyboard ?? TextInputType.text,

                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: textColor,
                ),

                onChanged: (text) {
                  // Additional functionality can be added here
                  if (onChange != null) {
                    onChange(text);
                  }
                },
              ),
            ),
            icon,
          ],
        ),
      ),
    );
  }

  static Widget textFieldCalendar(
    String description,
    double widthContainer,
    TextEditingController myController,
    bool isStartDate,
    VoidCallback onToggle,
    void Function(String) onChange,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 14.h, bottom: 8.h),
          child: SizedBox(
            width: widthContainer,
            child: Text(
              description,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        Container(
          height: 46.h,
          width: widthContainer,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(3.r)),
            border: Border.all(color: Color(0xFFDAE0E6), width: 2.w),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: TextField(
                      controller: myController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: '',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                          fontSize: 14.sp,
                        ),
                      ),
                      keyboardType: TextInputType.text,
                      cursorColor: Colors.black,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                      onChanged: (text) {
                        onChange(text);
                      },
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onToggle,
                  child: Icon(
                    isStartDate
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_up,
                    size: 20.w,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  static Widget textFieldViewCategory(
    String description,
    double widthContainer,
    String? selectItem,
    bool isOpenMenuCategory,
    VoidCallback onToggle,
    List<String> categoryMenu,
    void Function(String) onTapMenuElem,
    BuildContext context,
  ) {
    return Container(
      height:
          isOpenMenuCategory
              ? categoryMenu.isEmpty
                  ? 50.h
                  : null
              : 50.h,
      width: widthContainer,
      decoration: BoxDecoration(
        color: Provider.of<ThemeProvider>(context).containerColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
        border: Border.all(color: Colors.black, width: 2.w),
      ),
      child: GestureDetector(
        onTap: onToggle,

        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child:
              isOpenMenuCategory
                  ? Padding(
                    padding: EdgeInsets.only(top: 6.h, bottom: 12.h),
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              description,
                              style: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF8F9BB3),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children:
                                  categoryMenu.map((toElement) {
                                    return GestureDetector(
                                      onTap: () {
                                        onTapMenuElem(toElement);
                                      },
                                      child: Text(
                                        toElement,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ],
                        ),
                        Positioned(
                          right: 0.w,
                          top: 12.h,
                          child: GestureDetector(
                            onTap: onToggle,
                            child: SvgPicture.asset(
                              "assets/icons/arrow_up.svg",
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  : selectItem == ""
                  ? Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectItem == ""
                              ? description
                              : selectItem.toString(),
                          style: GoogleFonts.poppins(
                            color:
                                categoryMenu.contains(selectItem)
                                    ? Colors.black
                                    : Color(0xFF8F9BB3),
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      SvgPicture.asset("assets/icons/arrow_down.svg"),
                    ],
                  )
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            description,
                            style: GoogleFonts.poppins(
                              color: Color(0xFF8F9BB3),
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              selectItem == ""
                                  ? description
                                  : selectItem.toString(),
                              style: GoogleFonts.poppins(
                                color:
                                    categoryMenu.contains(selectItem)
                                        ? Colors.black
                                        : Color(0xFF8F9BB3),
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SvgPicture.asset("assets/icons/arrow_down.svg"),
                    ],
                  ),
        ),
      ),
    );
  }

  static Widget descriptionTextFieldForm(
    String description,
    double widthContainer,
    TextEditingController myController,

    FocusNode focus,
    BuildContext context, {
    Color? hintColor,
    Color? textColor,
  }) {
    return Container(
      width: widthContainer,
      height: 132.h,
      decoration: BoxDecoration(
        color: Provider.of<ThemeProvider>(context).containerColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: TextField(
          maxLines: null,
          focusNode: focus,
          controller: myController,
          decoration: InputDecoration(
            isDense: true,
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            labelText: description,
            labelStyle: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: hintColor,
            ),
          ),

          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: textColor,
          ),
          keyboardType: TextInputType.multiline,

          onChanged: (text) {},
        ),
      ),
    );
  }
}
