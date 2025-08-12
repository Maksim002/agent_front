import 'package:agent_flutter/auth/io/pin/viewModel/pin_view_model.dart';
import 'package:agent_flutter/auth/route/routes_names.dart';
import 'package:agent_flutter/utils/common/base_state_ful.dart';
import 'package:agent_flutter/utils/language/demo_localizations.dart';
import 'package:agent_flutter/utils/theme/app_dimensions.dart';
import 'package:agent_flutter/utils/theme/image_assets.dart';
import 'package:agent_flutter/utils/widgets/custom_button.dart';
import 'package:agent_flutter/utils/widgets/custom_pin.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends BaseStateFul<PinScreen> {
  final ValueNotifier<bool> shouldClearPin = ValueNotifier(false);
  final ValueNotifier<bool> errorValid = ValueNotifier(false);
  final TextEditingController pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PinViewModel>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.paddingMedium),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(),

              Image.asset(ImageAssets.icLogo),

              Padding(
                padding: EdgeInsets.only(top: context.padding_40),
                child: Text("pin_input".language
                ,style: TextStyle(fontSize: context.padding_20)
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: context.fontNormal),
                child: CustomPinField(
                  length: viewModel.lengthPin,
                  clearNotifier: shouldClearPin,
                  errorNotifier: errorValid,
                  onCompleted: (pin) {
                    errorValid.value = false;
                    pinController.text = pin;
                    if (pin.length == viewModel.lengthPin) {
                      hideKeyboard();
                    }
                  },
                ),
              ),

              Spacer(flex: viewModel.lengthPin),

              CustomButton(
                text: "phone_bottom_next".language,
                onPressed: () {
                  var value = viewModel.validPin(pinController.text);
                  if (value == true) {
                    Navigator.pushNamed(context, RouteNames.phone);
                  } else {
                    shouldClearPin.value = true;
                  }
                  errorValid.value = !(value);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
