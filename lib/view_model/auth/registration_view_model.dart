import 'package:go_router/go_router.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/config/app_strings.dart';
import 'package:sylo/src/models.dart';
import 'package:sylo/src/repository.dart';
import 'package:sylo/src/utils.dart';

final registrationViewModel =
    ChangeNotifierProvider((ref) => RegistrationViewModel());

// Define the provider
final registrationViewModelProvider = ChangeNotifierProvider.autoDispose(
      (ref) => RegistrationViewModel(),
);

class RegistrationViewModel extends ChangeNotifier {
  final authService = AuthBackend();


  final TextEditingController _registerEmailController =
      TextEditingController();
  final TextEditingController _registerPwdController = TextEditingController();
  final TextEditingController _registerPhoneController =
      TextEditingController();
  final TextEditingController _registerConfirmPwdController =
      TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  final TextEditingController _refCodeController = TextEditingController();
  CustomButtonState _buttonRegisterState = CustomButtonState(
    buttonState: ButtonState.disabled,
    text: TTexts.createAccount,
  );

  bool _obscurePasswordText = true;
  bool _obscureConfirmPwdText = true;
  bool _isChecked = false;
  bool isRegisteringUser = false;

  bool get isChecked => _isChecked;

  TextEditingController get registerEmailController => _registerEmailController;
  TextEditingController get registerPwdController => _registerPwdController;
  TextEditingController get dateController => _dateController;
  TextEditingController get registerPhoneController => _registerPhoneController;
  TextEditingController get registerConfirmPwdController =>
      _registerConfirmPwdController;
  TextEditingController get firstNameController => _firstNameController;
  TextEditingController get lastNameController => _lastNameController;
  TextEditingController get refCodeController => _refCodeController;
  CustomButtonState? get buttonRegisterState => _buttonRegisterState;
  bool get obscurePasswordText => _obscurePasswordText;

  bool get obscureConfirmPwdText => _obscureConfirmPwdText;

  void togglePwdVisibility() {
    _obscurePasswordText = !_obscurePasswordText;
    notifyListeners();
  }

  void toggleConfirmPwdVisibility() {
    _obscureConfirmPwdText = !_obscureConfirmPwdText;
    notifyListeners();
  }

  void toggleCheckerVisibility() {
    _isChecked = !_isChecked;
    updateRegisterButtonState();
    notifyListeners();
  }

  void updateRegisterButtonState() {
    if (_registerEmailController.text.isEmpty ||
        _registerPhoneController.text.isEmpty ||
        _firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty || _dateController.text.isEmpty
    ) {
      _buttonRegisterState = CustomButtonState(
        buttonState: ButtonState.disabled,
        text: TTexts.login,
      );
    } else {
      _buttonRegisterState = CustomButtonState(
        buttonState: ButtonState.idle,
        text: TTexts.login,
      );
    }
    notifyListeners();
  }

  Future<void> userRegistration(BuildContext context) async {


    try {
      _buttonRegisterState = CustomButtonState(
        buttonState: ButtonState.loading,
        text: TTexts.createAccount,
      );
      isRegisteringUser = true;
      notifyListeners();
      await authService
          .signUp(
        email: _registerEmailController.text.trim(),
        phoneNumber: _registerPhoneController.text.trim(),
        password: _registerPwdController.text,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        dateOfBirth: _dateController.text,
      )
          .then((value) async {
        if (value != null) {
          // print(value['status'].toString());
          //   final decodeResponse = jsonDecode(value.toString());
          final decodeResponse = value;
          logger.w(decodeResponse);
          if (value['success'].toString() == 'true') {
            _buttonRegisterState = CustomButtonState(
              buttonState: ButtonState.idle,
              text: TTexts.createAccount,
            );

            showToast(
              msg: value['message'].toString(),
              isError: false,
            );
            context.go(AppRouteNames.loginScreen);
          } else {
            showToast(
              msg: value['message'].toString(),
              isError: true,
            );
          }
        }
      }).whenComplete(() {
        _buttonRegisterState = CustomButtonState(
          buttonState: ButtonState.idle,
          text: TTexts.createAccount,
        );
        isRegisteringUser = false;
        notifyListeners();
      });
    } catch (e, s) {
      logger
        ..i('')
        ..e(s);
    }


  }
}
