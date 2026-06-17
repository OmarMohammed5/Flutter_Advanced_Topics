import 'package:doc_doc_app/core/helpers/spacing.dart';
import 'package:doc_doc_app/core/themes/text_styles.dart';
import 'package:doc_doc_app/core/widgets/app_text_button.dart';
import 'package:doc_doc_app/features/sign%20up/logic/cubit/signup_cubit.dart';
import 'package:doc_doc_app/features/sign%20up/widgets/already_have_an_account.dart';
import 'package:doc_doc_app/features/sign%20up/widgets/signup_bloc_listener.dart';
import 'package:doc_doc_app/features/sign%20up/widgets/signup_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create Account', style: TextStyles.font24BlueBold),
                  verticalSpace(8),
                  Text(
                    'Sign up now and start exploring all that our app has to offer. We\'re excited to welcome you to our community!',
                    style: TextStyles.font14GrayRegular,
                  ),
                  verticalSpace(18),
                  Column(
                    children: [
                      const SignupForm(),
                      verticalSpace(30),

                      AppTextButton(
                        buttonText: "Create Account",
                        textStyle: TextStyles.font16WhiteSemiBold,
                        onPressed: () {
                          validateThenDoSignup(context);
                        },
                      ),
                      verticalSpace(20),
                      AlreadyHaveAccountText(),
                      verticalSpace(30),
                      SignupBlocListener(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoSignup(BuildContext context) {
    if (context.read<SignupCubit>().fromKey.currentState!.validate()) {
      context.read<SignupCubit>().emitSignupStates();
    }
  }
}
