import 'package:fermentation/hive/hive_boxes.dart';
import 'package:fermentation/hive/model/progress_model.dart';
import 'package:fermentation/main.dart';
import 'package:fermentation/my_text_field.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class AddProcessPage extends StatefulWidget {
  AddProcessPage({super.key, this.progressModel, this.indexKey});
  ProgressModel? progressModel;
  int? indexKey;
  @override
  State<AddProcessPage> createState() => _AddProcessPageState();
}

class _AddProcessPageState extends State<AddProcessPage> {
  final TextEditingController processNameController = TextEditingController();
  final List<TextEditingController> productNameController = [
    TextEditingController(),
  ];
  final TextEditingController humidityController = TextEditingController();
  final TextEditingController temperatureController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController fermentationTimeController =
      TextEditingController();
  Uint8List? _image;
  Future getLostData() async {
    XFile? picker = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picker == null) return;
    List<int> imageBytes = await picker.readAsBytes();
    _image = Uint8List.fromList(imageBytes);
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.progressModel != null) {
      processNameController.text = widget.progressModel!.name;
      productNameController.clear();
      for (var product in widget.progressModel!.productName) {
        productNameController.add(TextEditingController(text: product));
      }
      temperatureController.text = widget.progressModel!.temperature;
      humidityController.text = widget.progressModel!.humidity;
      fermentationTimeController.text = widget.progressModel!.fermentationTime;
      descriptionController.text = widget.progressModel!.description;

      _image = widget.progressModel!.image;
    }
  }

  @override
  void dispose() {
    humidityController.dispose();
    temperatureController.dispose();
    descriptionController.dispose();
    fermentationTimeController.dispose();
    super.dispose();
  }

  FocusNode temperatureNode = FocusNode();
  FocusNode descriptionNode = FocusNode();
  FocusNode fermentationTimeNode = FocusNode();
  FocusNode humidityNode = FocusNode();
  bool get isValid {
    // Check if process name is not empty
    if (processNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter process name')),
      );
      return false;
    }

    // Check if at least one product name is entered
    bool hasProductName = false;
    for (var controller in productNameController) {
      if (controller.text.trim().isNotEmpty) {
        hasProductName = true;
        break;
      }
    }
    if (!hasProductName) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least one product name')),
      );
      return false;
    }

    // Validate temperature (should be a number without the ˚C unit)
    final tempValue = temperatureController.text.trim();
    if (tempValue.isEmpty || double.tryParse(tempValue) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid temperature')),
      );
      return false;
    }

    // Validate humidity (should be a number without the % unit)
    final humValue = humidityController.text.trim();
    if (humValue.isEmpty || double.tryParse(humValue) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid humidity')),
      );
      return false;
    }

    // Validate fermentation time (should be a positive integer)
    final timeValue = fermentationTimeController.text.trim();
    if (timeValue.isEmpty || int.tryParse(timeValue) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid fermentation time')),
      );
      return false;
    }

    // Check if image is selected
    if (_image == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please add an image')));
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        alignment: Alignment.topCenter,
        child: KeyboardActions(
          config: KeyboardActionsConfig(
            keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
            nextFocus: false,
            actions: [
              KeyboardActionsItem(focusNode: temperatureNode),
              KeyboardActionsItem(focusNode: humidityNode),
              KeyboardActionsItem(focusNode: fermentationTimeNode),
              KeyboardActionsItem(focusNode: descriptionNode),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                AppBarWidget(title: "Add a process"),

                SizedBox(height: 32.h),
                MyTextField.textFieldForm(
                  "Enter process name",
                  330.w,
                  textColor: themeProvider.iconColor,
                  hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                  processNameController,
                  context: context,
                ),
                SizedBox(height: 14.h),
                for (
                  int index = 0;
                  index < productNameController.length;
                  index++
                ) ...[
                  MyTextField.textFieldForm(
                    "Enter product name",
                    330.w,
                    textColor: themeProvider.iconColor,
                    hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                    productNameController[index],
                    context: context,
                  ),
                  SizedBox(height: 14.h),
                ],
                GestureDetector(
                  onTap: () {
                    productNameController.add(TextEditingController());
                    setState(() {});
                  },
                  child: Text(
                    "+ Add",
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: themeProvider.orangeColor,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                MyTextField.textFieldIcon(
                  "Temperature",
                  330.w,
                  temperatureController,
                  textColor: themeProvider.iconColor,
                  hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                  Text(
                    "˚C",
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  keyboard: TextInputType.number,
                  myNode: temperatureNode,
                  context: context,
                ),
                SizedBox(height: 14.h),
                MyTextField.textFieldIcon(
                  "Humidity",
                  330.w,
                  humidityController,
                  textColor: themeProvider.iconColor,
                  hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                  Text(
                    "%",
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  myNode: humidityNode,
                  keyboard: TextInputType.number,
                  context: context,
                ),
                SizedBox(height: 14.h),
                MyTextField.textFieldIcon(
                  "Fermentation time",
                  330.w,
                  fermentationTimeController,
                  textColor: themeProvider.iconColor,
                  hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                  Text(
                    "hours",
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  myNode: fermentationTimeNode,
                  keyboard: TextInputType.number,
                  context: context,
                ),
                SizedBox(height: 14.h),
                MyTextField.descriptionTextFieldForm(
                  "Description",
                  330.w,
                  textColor: themeProvider.iconColor,
                  hintColor: themeProvider.iconColor.withValues(alpha: 0.6),
                  descriptionController,
                  descriptionNode,
                  context,
                ),
                SizedBox(height: 14.h),
                GestureDetector(
                  onTap: () async {
                    await getLostData();
                  },
                  child: Container(
                    width: 330.w,
                    height: 132.h,
                    decoration: BoxDecoration(
                      image:
                          _image != null
                              ? DecorationImage(
                                image: MemoryImage(_image!),
                                fit: BoxFit.fill,
                              )
                              : null,
                      color: Provider.of<ThemeProvider>(context).containerColor,
                      borderRadius: BorderRadius.all(Radius.circular(12.r)),
                    ),
                    child: Center(
                      child: Text(
                        "+ Add",
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: themeProvider.orangeColor.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom,
                  ),
                  child: SettingElement(
                    accentColor: themeProvider.orangeColor,
                    title: 'Save',
                    onTap: () {
                      if (isValid) {
                        // Form is valid, proceed with saving
                        if (widget.progressModel != null &&
                            widget.indexKey != null) {
                          Hive.box<ProgressModel>(HiveBoxes.progressModel).put(
                            widget.indexKey,
                            ProgressModel(
                              time: widget.progressModel!.time,
                              name: processNameController.text,
                              productName:
                                  productNameController
                                      .map((toElement) => toElement.text)
                                      .toList(),
                              temperature: temperatureController.text,
                              humidity: humidityController.text,
                              fermentationTime: fermentationTimeController.text,

                              description: descriptionController.text,
                              image: _image!,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Process update successfully'),
                            ),
                          );
                          // Here you would typically save the data and navigate back
                          Navigator.pop(context);
                        } else {
                          Hive.box<ProgressModel>(HiveBoxes.progressModel).add(
                            ProgressModel(
                              time: DateTime.now(),
                              name: processNameController.text,
                              productName:
                                  productNameController
                                      .map((toElement) => toElement.text)
                                      .toList(),
                              temperature: temperatureController.text,
                              humidity: humidityController.text,
                              fermentationTime: fermentationTimeController.text,

                              description: descriptionController.text,
                              image: _image!,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Process saved successfully'),
                            ),
                          );
                          // Here you would typically save the data and navigate back
                          Navigator.pop(context);
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
