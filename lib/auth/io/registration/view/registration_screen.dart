import 'package:agent_flutter/auth/Response/model/registration_user.dart';
import 'package:agent_flutter/auth/io/registration/viewModel/registration_view_model.dart';
import 'package:agent_flutter/utils/common/base_state_ful.dart';
import 'package:agent_flutter/utils/language/demo_localizations.dart';
import 'package:agent_flutter/utils/theme/app_dimensions.dart';
import 'package:agent_flutter/utils/theme/image_assets.dart';
import 'package:agent_flutter/utils/widgets/CustomTextField.dart';
import 'package:agent_flutter/utils/widgets/custom_button.dart';
import 'package:agent_flutter/utils/widgets/custom_number_field.dart';
import 'package:agent_flutter/utils/widgets/custom_password_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends BaseStateFul<RegistrationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FocusNode nameFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<RegistrationViewModel>(context);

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

              CustomTextField(
                 controller: nameController,
                 focusNode: nameFocus,
                 nextFocusNode: phoneFocus,
                 hintText: "registration_fcs".language,
               ),

              SizedBox(height: 16),

              CustomNumberField(
                controller: phoneController,
                focusNode: phoneFocus,
                nextFocusNode: passwordFocus,
                hintText: viewModel.mask,
                mask: viewModel.mask,
              ),

              SizedBox(height: 16),

              CustomPasswordField(
                controller: passwordController,
                focusNode: passwordFocus,
                hintText: "registration_password".language,
              ),

              Spacer(flex: 4),

              CustomButton(text: "registration_bottom".language, onPressed:() {
                  viewModel.registration(
                      RegistrationUser(
                          nameController.text,
                          phoneController.text,
                          passwordController.text
                      )
                  );
              },)
            ],
          ),
        ),
      ),
    );
  }
}