import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/utils.dart';

import '../../../../../src/config.dart';

class KycSetUpScreen extends ConsumerStatefulWidget {
  const KycSetUpScreen({super.key});

  @override
  ConsumerState<KycSetUpScreen> createState() => _KycSetUpScreenState();
}

class _KycSetUpScreenState extends ConsumerState<KycSetUpScreen> {

  String? selectedDocument;
  File? documentFile;
  File? personalPhotoFile;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  List<String> documentTypes = [
    'Passport',
    'Driver\'s License',
    'National ID',
  ];

  Future<void> picPhotoFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {

      setState(() {
        personalPhotoFile = File(result.files.first.path!);

      });

      // logger.w(dFile?.path);
      // logger.w(documentFile?.path);
      logger.w(personalPhotoFile?.path);


    } else {
      // User canceled the picker
    }
  }

  Future<void> picDocFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {

      setState(() {
        documentFile = File(result.files.first.path!);

      });

      logger.w(documentFile?.path);


    } else {
      // User canceled the picker
    }
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dobController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  final kycFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    var profileProvider = ref.watch(profileViewModel);
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('KYC Verification'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const TextView(
              text: 'Submit your information to complete the verification process',
            ),
            const SizedBox(height: 20),

            Form( key: kycFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

              /// Document Type Dropdown
              const Text("OFFICIAL DOCUMENT TYPE"),
              const SizedBox(height: 5),
              DropdownButtonFormField<String>(
                dropdownColor: AppColors.kTextFieldBackground,
                initialValue: selectedDocument,
                hint: TextView( text: selectedDocument ?? "Select Document"),
                onChanged: (value) {
                  setState(() {
                    selectedDocument = value;
                  });
                },
                items: documentTypes
                    .map((doc) => DropdownMenuItem(
                  value: doc,
                  child: TextView( text:doc),
                ))
                    .toList(),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.kTextFieldBackground,
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.kPrimary1, width: 0.5),),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.kPrimary1, width: 0.5),),
                  border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.kPrimary1, width: 0.5),),
               //   border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.kPrimary1, width: 2),),
                ),
              ),
              const SizedBox(height: 20),

              /// Upload Document Photo
              const Text("UPLOAD DOCUMENT PHOTO"),
              const SizedBox(height: 5),
               uploadDocBox(),
              const SizedBox(height: 20),

              /// Upload Personal Photo
              const Text("PERSONAL PHOTO"),
              const SizedBox(height: 5),
                    uploadPhotoBox(),

              const SizedBox(height: 20),

              /// First Name
              CustomTextField(controller:  firstNameController, hint:  "Enter first name", fieldLabel: "FIRST NAME",
                  validator: (value) => Validators().validateEmptyTextField(value.toString()),),
              const SizedBox(height: 20),

              const SizedBox(height: 5),
              CustomTextField(controller: lastNameController, hint:  "Enter last name", fieldLabel: "LAST NAME",
                validator: (value) => Validators().validateEmptyTextField(value.toString()),),
              const SizedBox(height: 20),

              const SizedBox(height: 5),
              CustomTextField(
                controller: dobController,
                readOnly: true,
                 hint: "dd/mm/yyyy", fillColor: AppColors.kGrey,
                onTap: selectDate, fieldLabel: "DATE OF BIRTH",
                validator: (value) => Validators().validateEmptyTextField(value.toString()),
              ),
              const SizedBox(height: 30),

            ],)),
            /// Buttons
            DefaultButtonMain(
              buttonState: selectedDocument != null && documentFile != null && personalPhotoFile !=null ? profileProvider.buttonSubmitKYCState.buttonState : ButtonState.disabled,
              text: "SUBMIT",
              onPressed: (){
                if (kycFormKey.currentState!.validate()) {
                  kycFormKey.currentState!.save();
                  profileProvider.submitKYC(context, documentType: selectedDocument!, firstName: firstNameController.text,
                      lastName: lastNameController.text, personalPhoto: personalPhotoFile!,
                      documentPhoto: documentFile!, dateOfBirth: dobController.text );
                }


              },
            )
          ],
        ),
      ),
    );
  }

  Widget uploadPhotoBox() {
    return GestureDetector(
      onTap: () => picPhotoFile(),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.kGrey,
          border: Border.all(color: AppColors.kTextFieldBackground,),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: personalPhotoFile == null
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.file_upload, color: AppColors.kPrimary1,),
              SizedBox(height: 5),
              TextView( text: personalPhotoFile != null ? personalPhotoFile!.path.toString():'No file selected'),
            ],
          )
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.file_download_done, color: AppColors.kPrimary1,),
              SizedBox(height: 5),
              TextView( text:  personalPhotoFile!.path.toString().split('/').last, maxLines: 3,),
            ],
          )
        ),
      ),
    );
  }

  Widget uploadDocBox() {
    return GestureDetector(
      onTap: () => picDocFile(),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.kGrey,
          border: Border.all(color: AppColors.kTextFieldBackground,),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: documentFile == null
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.file_upload, color: AppColors.kPrimary1,),
              SizedBox(height: 5),
              TextView( text: documentFile != null ? documentFile!.path.toString():'No file selected'),
            ],
          )
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.file_download_done, color: AppColors.kPrimary1,),
              SizedBox(height: 5),
              TextView( text:  documentFile!.path.toString().split('/').last, maxLines: 3,),
            ],
          )
            //TextView( text: documentFile!.parent.absolute.toString(), maxLines: 3,),
        ),
      ),
    );
  }
  
}