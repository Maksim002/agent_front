import 'package:agent_flutter/auth/io/password/viewModel/password_view_model.dart';
import 'package:agent_flutter/auth/route/routes_names.dart';
import 'package:agent_flutter/utils/common/base_state_ful.dart';
import 'package:agent_flutter/utils/language/demo_localizations.dart';
import 'package:agent_flutter/utils/theme/app_dimensions.dart';
import 'package:agent_flutter/utils/theme/image_assets.dart';
import 'package:agent_flutter/utils/widgets/custom_button.dart';
import 'package:agent_flutter/utils/widgets/custom_password_field.dart';
import 'package:agent_flutter/utils/widgets/error_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PasswordScreen extends StatefulWidget {
const PasswordScreen({super.key});

@override
State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends BaseStateFul<PasswordScreen> {
  final TextEditingController passwordController = TextEditingController();

  final FocusNode passwordFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PasswordViewModel>(context);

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

              CustomPasswordField(
                controller: passwordController,
                focusNode: passwordFocus,
                hintText: "password_input".language,
              ),
              Spacer(flex: 4),

              CustomButton(text: "phone_bottom_next".language, onPressed:() {
                if(viewModel.validPassword(passwordController.text) == true) {
                  Navigator.pushNamed(context, RouteNames.password);
                } else {
                  ErrorDialog.show(context, "password_error".language);
                }
              },)
            ],
          ),
        ),
      ),
    );
  }
}

