import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fermentation/hive/hive_boxes.dart';
import 'package:fermentation/hive/model/progress_model.dart';
import 'package:fermentation/main.dart';
import 'package:fermentation/pages/add_process_page.dart';
import 'package:fermentation/pages/detail_page.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

class ProcessHistoryPage extends StatefulWidget {
  const ProcessHistoryPage({super.key});

  @override
  State<ProcessHistoryPage> createState() => _ProcessHistoryPageState();
}

class _ProcessHistoryPageState extends State<ProcessHistoryPage> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: ValueListenableBuilder(
          valueListenable:
              Hive.box<ProgressModel>(HiveBoxes.progressModel).listenable(),
          builder: (context, Box<ProgressModel> box, _) {
            final listProgressModel =
                box.values
                    .where(
                      (element) => element.name.toLowerCase().contains(
                        searchController.text.toLowerCase(),
                      ),
                    )
                    .toList();
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    AppBarWidget(title: "Process history"),
                    SizedBox(height: 34.h),
                    SizedBox(
                      width: 336.w,
                      height: 51.69.h,
                      child: Stack(
                        children: [
                          Container(
                            width: 336.w,
                            height: 51.69.h,
                            decoration: BoxDecoration(
                              color: themeProvider.containerColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(43.94.r),
                              ),
                              border: Border.all(
                                color: themeProvider.yellowColor,
                                width: 2.w,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Center(
                                child: TextField(
                                  controller: searchController,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: "Search here",
                                    hintStyle: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      color: themeProvider.yellowColor,
                                    ),
                                  ),
                                  keyboardType: TextInputType.text,

                                  style: TextStyle(
                                    fontFamily: 'Helvetica',
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),

                                  onChanged: (text) {
                                    // Additional functionality can be added here
                                  },
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              width: 51.69.w,
                              height: 51.69.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: themeProvider.orangeColor,
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "assets/icons/search.svg",
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) => AddProcessPage(),
                          ),
                        );
                      },
                      child: Container(
                        width: 337.w,
                        height: 44.h,
                        margin: EdgeInsets.only(top: 20.h, bottom: 34.h),
                        decoration: BoxDecoration(
                          color: themeProvider.orangeColor,
                          borderRadius: BorderRadius.all(Radius.circular(30.r)),
                        ),
                        child: Center(
                          child: Text(
                            "+Add",
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: themeProvider.containerColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 338.w,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "List of processes",
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: context.watch<ThemeProvider>().titleColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),

                    ...List.generate(listProgressModel.length, (index) {
                      final progressModel = listProgressModel.elementAt(index);
                      final indexKey = box.keyAt(
                        box.values.toList().indexOf(progressModel),
                      );
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: UpcomingEnteries(
                          progressModel: progressModel,
                          indexKey: indexKey,
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class UpcomingEnteries extends StatefulWidget {
  UpcomingEnteries({
    super.key,
    required this.progressModel,
    required this.indexKey,
  });
  ProgressModel progressModel;
  int indexKey;
  @override
  State<UpcomingEnteries> createState() => _UpcomingEnteriesState();
}

class _UpcomingEnteriesState extends State<UpcomingEnteries> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      width: 339.w,

      alignment: Alignment.topCenter,
      padding: EdgeInsets.only(
        top: 17.39.h,
        left: 12.42.w,
        bottom: 14.44.h,
        right: 15.w,
      ),
      decoration: BoxDecoration(
        color: themeProvider.containerColor,
        borderRadius: BorderRadius.all(Radius.circular(19.87.r)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: MemoryImage(widget.progressModel.image),
                fit: BoxFit.fill,
              ),
              borderRadius: BorderRadius.all(Radius.circular(12.r)),
              border: Border.all(color: themeProvider.orangeColor, width: 2.w),
            ),
          ),
          SizedBox(width: 21.w),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder:
                        (BuildContext context) => DetailPage(
                          progressModel: widget.progressModel,
                          indexKey: widget.indexKey,
                        ),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.progressModel.name,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                      color: context.watch<ThemeProvider>().titleColor,
                    ),
                  ),
                  Text(
                    widget.progressModel.description,
                    style: TextStyle(
                      height: 1.4,
                      fontFamily: 'Helvetica',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: context.watch<ThemeProvider>().titleColor,
                    ),
                  ),
                  Text(
                    "${widget.progressModel.fermentationTime} hours",
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: context.watch<ThemeProvider>().orangeColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(alignment: Alignment.topRight, child: _buildDropdown()),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        onChanged: (value) {
          if (value == "Edit") {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder:
                    (BuildContext context) => AddProcessPage(
                      progressModel: widget.progressModel,
                      indexKey: widget.indexKey,
                    ),
              ),
            );
          } else if (value == "Delete") {
            Hive.box<ProgressModel>(
              HiveBoxes.progressModel,
            ).delete(widget.indexKey);
          }
        },
        customButton: SvgPicture.asset("assets/icons/more.svg"),

        items: [
          DropdownMenuItem(
            value: "Edit",
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.w),
              child: Row(
                children: [
                  Icon(Icons.edit),
                  SizedBox(width: 5.w),
                  Text(
                    "Edit",
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          DropdownMenuItem(
            value: "Enter",
            child: Divider(height: 1.h, color: Color(0xFF959595)),
          ),
          DropdownMenuItem(
            value: "Delete",
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.w),
              child: Row(
                children: [
                  Icon(Icons.delete_outline_rounded),
                  SizedBox(width: 5.w),
                  Text(
                    "Delete",
                    style: GoogleFonts.inter(
                      color: Color(0xFFDD2E44),
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],

        dropdownStyleData: DropdownStyleData(
          maxHeight: 191.h,
          width: 159.w,
          padding: const EdgeInsets.all(0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xFFE9E9E9),
          ),
          offset: Offset(-130.w, -10),
        ),
        menuItemStyleData: MenuItemStyleData(
          padding: EdgeInsets.all(0),
          customHeights: [31.h, 1.h, 31.h],
        ),
      ),
    );
  }
  // Widget _buildDropdown() {
  //   return DropdownButtonHideUnderline(
  //     child: DropdownButton2(
  //       onChanged: (value) {},
  //       customButton: SvgPicture.asset("assets/icons/more.svg"),

  //       items: [
  //         DropdownMenuItem(
  //           value: "Schedule a visit",
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 7.w),
  //             child: Row(
  //               children: [
  //                 SvgPicture.asset("assets/icons/visit.svg"),
  //                 SizedBox(width: 5.w),
  //                 Text(
  //                   "Schedule a visit",
  //                   style: GoogleFonts.inter(
  //                     color: Colors.black,
  //                     fontWeight: FontWeight.w400,
  //                     fontSize: 14.sp,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         DropdownMenuItem(
  //           value: "Enter",

  //           child: Divider(height: 1.h, color: Color(0xFF959595)),
  //         ),
  //         DropdownMenuItem(
  //           value: "Edit",
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 7.w),
  //             child: Row(
  //               children: [
  //                 SvgPicture.asset("assets/icons/redact.svg"),
  //                 SizedBox(width: 5.w),
  //                 Text(
  //                   "Edit",
  //                   style: GoogleFonts.inter(
  //                     color: Colors.black,
  //                     fontWeight: FontWeight.w400,
  //                     fontSize: 14.sp,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         DropdownMenuItem(
  //           value: "Enter",
  //           child: Divider(height: 1.h, color: Color(0xFF959595)),
  //         ),
  //         DropdownMenuItem(
  //           value: "Delete",
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 7.w),
  //             child: Row(
  //               children: [
  //                 SvgPicture.asset("assets/icons/delete.svg"),
  //                 SizedBox(width: 5.w),
  //                 Text(
  //                   "Delete",
  //                   style: GoogleFonts.inter(
  //                     color: Color(0xFFDD2E44),
  //                     fontWeight: FontWeight.w400,
  //                     fontSize: 14.sp,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //       dropdownStyleData: DropdownStyleData(
  //         maxHeight: 191.h,
  //         width: 159.w,
  //         padding: const EdgeInsets.all(0),
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(12.r),
  //           color: const Color(0xFFE9E9E9),
  //         ),
  //         offset: Offset(-130.w, -10),
  //       ),
  //       menuItemStyleData: MenuItemStyleData(
  //         padding: EdgeInsets.all(0),
  //         customHeights: [31.h, 1.h, 31.h, 1.h, 31.h],
  //       ),
  //     ),
  //   );
  // }
}

class MenuElem {
  bool isOpen;
  String selectedElem;
  List<String> listElements;

  MenuElem({
    required this.isOpen,
    required this.selectedElem,
    required this.listElements,
  });
}
