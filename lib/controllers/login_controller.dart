import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
import '../constants/path_constant.dart';

class LoginController {
  Artboard? artboard;

  SMIInput<bool>? isChecking;
  SMIInput<bool>? isHandsUp;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;

  Future<void> init() async {
    final data = await rootBundle.load(AppAssets.loginBear);
    final file = RiveFile.import(data);
    final artboardLocal = file.mainArtboard;

    final controller =
        StateMachineController.fromArtboard(artboardLocal, 'Login Machine');

    if (controller != null) {
      artboardLocal.addController(controller);

      isChecking = controller.findInput('isChecking');
      isHandsUp = controller.findInput('isHandsUp');
      trigSuccess = controller.findInput('trigSuccess') as SMITrigger?;
      trigFail = controller.findInput('trigFail') as SMITrigger?;
    }

    artboard = artboardLocal;
  }

  void onEmailFocus() {
    isChecking?.value = true;
    isHandsUp?.value = false;
  }

  void onPasswordFocus() {
    isHandsUp?.value = true;
    isChecking?.value = false;
  }

  void onLoginSuccess() {
    isChecking?.value = false;
    isHandsUp?.value = false;
    trigSuccess?.fire();
  }

  void onLoginFail() {
    trigFail?.fire();
  }
}