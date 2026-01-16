import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/assets_manager.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/widgets/custom_button.dart';
import 'package:hungry/core/widgets/custom_snack.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_model.dart';
import 'package:hungry/features/auth/presentation/view/login_view.dart';
import 'package:hungry/features/auth/presentation/widgets/custom_user_textfield.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _visa = TextEditingController();

  bool isGuest = false;

  UserModel? userModel;
  String? selectedImage;
  bool isLoading = false;
  bool isLoadingLogout = false;
  AuthRepo authRepo = AuthRepo();

  Future<void> autoLogin() async {
    final user = await authRepo.autoLogin();
    setState(() => isGuest = authRepo.isGuest);
    if (user != null) setState(() => userModel = user);
  }

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errorMsg = 'Error in profile';
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  Future<void> updateProfileData() async {
    try {
      setState(() => isLoading = true);
      final user = await authRepo.updateProfileData(
        name: _name.text.trim(),
        email: _email.text.trim(),
        address: _address.text.trim(),
        imagePath: selectedImage,
        visa: _visa.text.trim(),
      );
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(customSnack('Profile updated successfully'));
      setState(() => userModel = user);
      await getProfileData();
    } catch (e) {
      setState(() => isLoading = false);
      String errorMsg = 'Failed to update profile';
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  Future<void> logout() async {
    setState(() => isLoadingLogout = true);
    await authRepo.logout();
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (c) => LoginView()),
    );
    setState(() => isLoadingLogout = false);
  }

  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage.path;
      });
    }
  }

  @override
  void initState() {
    autoLogin();
    getProfileData().then((v) {
      _name.text = userModel?.name.toString() ?? "Sonic";
      _email.text = userModel?.email.toString() ?? "Knuckles@gmail.com";
      _address.text = userModel?.address ?? "55Dubai, UAE";
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!isGuest) {
      return RefreshIndicator(
        displacement: 55,
        color: AppColors.primaryColor,
        backgroundColor: Colors.white,
        onRefresh: () async {
          await getProfileData();
        },
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: AppColors.primaryColor,
            appBar: AppBar(
              toolbarHeight: 0.0,
              scrolledUnderElevation: 0.0,
              backgroundColor: AppColors.primaryColor,
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                child: Skeletonizer(
                  ignorePointers: false,
                  enabled: userModel == null,
                  child: Column(
                    children: [
                      Gap(10),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(
                              Iconsax.arrow_left,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 0,
                            ),
                            child: SvgPicture.asset(
                              AssetsManager.settingIcon,
                              width: 20,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 3, color: Colors.white),
                          color: Colors.grey.shade300,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child:
                            selectedImage != null
                                ? Image.file(
                                  File(selectedImage!),
                                  fit: BoxFit.cover,
                                )
                                : (userModel?.image != null &&
                                    userModel!.image!.isNotEmpty)
                                ? Image.network(
                                  userModel!.image!,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, err, builder) =>
                                          Icon(Iconsax.user),
                                )
                                : Icon(Iconsax.user),
                      ),
                      Gap(10),
                      CustomButton(
                        width: 250,
                        height: 40,
                        text: 'Upload image',
                        textStyle: getSmallTextStyle(fontSize: 14),
                        onPressed: pickImage,
                      ),
                      Gap(20),
                      CustomUserTextfield(controller: _name, label: "Name"),
                      Gap(20),
                      CustomUserTextfield(controller: _email, label: "Email"),
                      Gap(20),
                      CustomUserTextfield(
                        controller: _address,
                        label: "Address",
                      ),
                      Gap(15),
                      Divider(),
                      Gap(5),
                      userModel?.visa == null
                          ? CustomUserTextfield(
                            controller: _visa,
                            textInputType: TextInputType.number,
                            label: "ADD VISA CARD",
                          )
                          : ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            tileColor: AppColors.visaColor,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5,
                            ),
                            leading: Image.asset(
                              AssetsManager.profileVisa,
                              width: 60,
                            ),
                            title: Text(
                              "Debit card",
                              style: getBodyTextStyle(color: Colors.black),
                            ),
                            subtitle: Text(
                              userModel?.visa ?? "*************3243",
                              style: getBodyTextStyle(color: Colors.black),
                            ),
                            trailing: Text(
                              "Default",
                              style: getSmallTextStyle(),
                            ),
                          ),
                      Gap(200),
                    ],
                  ),
                ),
              ),
            ),
            bottomSheet: Container(
              height: 100,
              decoration: BoxDecoration(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    isLoading
                        ? CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        )
                        : GestureDetector(
                          onTap: updateProfileData,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 20,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Edit profile",
                                  style: getSmallTextStyle(color: Colors.white),
                                ),
                                Gap(5),
                                Icon(Iconsax.edit, color: Colors.white),
                              ],
                            ),
                          ),
                        ),
                    Gap(10),
                    isLoadingLogout
                        ? CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        )
                        : GestureDetector(
                          onTap: logout,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 17,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: AppColors.primaryColor),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              children: [
                                Text("Logout", style: getSmallTextStyle()),
                                Gap(5),
                                Icon(Iconsax.logout),
                              ],
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    } else if (isGuest) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Guest users cannot access profile",
              style: getBodyTextStyle(),
            ),
            Gap(10),
            CustomButton(
              width: 250,
              height: 50,
              text: "Login",
              textStyle: getSmallTextStyle(color: Colors.white),
              bgColor: AppColors.primaryColor,
              onPressed: () async {
                await Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (c) => LoginView()),
                );
              },
            ),
          ],
        ),
      );
    }
    return SizedBox();
  }
}
