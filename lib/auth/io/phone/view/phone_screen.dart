import 'package:agent_flutter/auth/io/phone/viewModel/phone_view_model.dart';
import 'package:agent_flutter/auth/route/routes_names.dart';
import 'package:agent_flutter/utils/common/base_state_ful.dart';
import 'package:agent_flutter/utils/language/demo_localizations.dart';
import 'package:agent_flutter/utils/theme/app_dimensions.dart';
import 'package:agent_flutter/utils/theme/image_assets.dart';
import 'package:agent_flutter/utils/widgets/custom_button.dart';
import 'package:agent_flutter/utils/widgets/custom_number_field.dart';
import 'package:agent_flutter/utils/widgets/error_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends BaseStateFul<PhoneScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FocusNode phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PhoneViewModel>(context);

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

              Spacer(),

              // CustomField(
              //   controller: _emailController,
              //   focusNode: _emailFocus,
              //   nextFocusNode: _passwordFocus,
              //   hintText: "Add Phone",
              // ),

              CustomNumberField(
                controller: phoneController,
                focusNode: phoneFocus,
                hintText: viewModel.mask,
                mask: viewModel.mask,
              ),

              // Padding(
              //   padding: const EdgeInsets.only(top: 16),
              //   child: CustomPasswordField(
              //     controller: _passwordController,
              //     focusNode: _passwordFocus,
              //     hintText: "Add Password",
              //   ),
              // ),
               Spacer(flex: 4),

              CustomButton(text: "phone_bottom_next".language, onPressed:() {
                if(viewModel.validPhone(phoneController.text) == true) {
                  Navigator.pushNamed(context, RouteNames.password);
                } else {
                  ErrorDialog.show(context,  "phone_error".language);
                }
              },)
            ],
          ),
        ),
      ),
    );
  }
}
