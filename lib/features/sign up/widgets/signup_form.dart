import 'package:doc_doc_app/core/helpers/app_regex.dart';
import 'package:doc_doc_app/core/helpers/spacing.dart';
import 'package:doc_doc_app/core/widgets/app_text_form_field.dart';
import 'package:doc_doc_app/features/login/ui/widgets/password_validations.dart';
import 'package:doc_doc_app/features/sign%20up/logic/cubit/signup_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  bool passwordVisible = true;
  bool passwordVisibleConf = true;

  bool hasLowercase = false;
  bool hasUppercase = false;
  bool hasSpecialCharacters = false;
  bool hasNumber = false;
  bool hasMinLength = false;

  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    passwordController = context.read<SignupCubit>().passwordController;
    setupPasswordControllerListener();
  }

  void setupPasswordControllerListener() {
    passwordController.addListener(() {
      setState(() {
        hasLowercase = AppRegex.hasLowerCase(passwordController.text);
        hasUppercase = AppRegex.hasUpperCase(passwordController.text);
        hasSpecialCharacters = AppRegex.hasSpecialCharacter(
          passwordController.text,
        );
        hasNumber = AppRegex.hasNumber(passwordController.text);
        hasMinLength = AppRegex.hasMinLength(passwordController.text);
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignupCubit>().fromKey,
      child: Column(
        children: [
          AppTextFormField(
            controller: context.read<SignupCubit>().nameController,
            hintText: "Name",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your name";
              }
            },
          ),
          verticalSpace(16),
          AppTextFormField(
            controller: context.read<SignupCubit>().phoneController,

            hintText: "Phone",
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isPhoneNumberValid(value)) {
                return "Please enter a valid phone number";
              }
            },
          ),
          verticalSpace(16),

          AppTextFormField(
            controller: context.read<SignupCubit>().emailController,

            hintText: "Email",
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isEmailValid(value)) {
                return "Please enter a valid email address";
              }
            },
          ),
          verticalSpace(16),

          AppTextFormField(
            controller: context.read<SignupCubit>().passwordController,

            hintText: "Password",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter a valid password";
              }
            },
            isObscureText: passwordVisible,
            suffixIcon: IconButton(
              icon: passwordVisible
                  ? Icon(Icons.visibility_off)
                  : Icon(Icons.visibility),
              onPressed: () {
                setState(() {
                  passwordVisible = !passwordVisible;
                });
              },
            ),
          ),
          verticalSpace(16),

          AppTextFormField(
            controller: context
                .read<SignupCubit>()
                .passwordConfirmationController,
            hintText: "Password Confirmation",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter a valid password";
              }
            },
            isObscureText: passwordVisibleConf,
            suffixIcon: IconButton(
              icon: passwordVisibleConf
                  ? Icon(Icons.visibility_off)
                  : Icon(Icons.visibility),
              onPressed: () {
                setState(() {
                  passwordVisibleConf = !passwordVisibleConf;
                });
              },
            ),
          ),
          verticalSpace(16),
          PasswordValidations(
            hasLowerCase: hasLowercase,
            hasUpperCase: hasUppercase,
            hasSpecialCharacters: hasSpecialCharacters,
            hasNumber: hasNumber,
            hasMinLength: hasMinLength,
          ),
        ],
      ),
    );
  }
}
