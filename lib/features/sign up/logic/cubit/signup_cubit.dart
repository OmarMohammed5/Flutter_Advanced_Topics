import 'package:doc_doc_app/core/networking/api_result.dart';
import 'package:doc_doc_app/features/sign%20up/data/models/signup_request_body.dart';
import 'package:doc_doc_app/features/sign%20up/data/repos/signup_repo.dart';
import 'package:doc_doc_app/features/sign%20up/logic/cubit/signup_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _signupRepo;
  SignupCubit(this._signupRepo) : super(SignupState.initial());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConfirmationController =
      TextEditingController();

  final fromKey = GlobalKey<FormState>();

  void emitSignupStates() async {
    emit(SignupState.loading());
    final response = await _signupRepo.signup(
      SignupRequestBody(
        name: nameController.text,
        phone: phoneController.text,
        email: emailController.text,
        password: passwordController.text,
        passwordConfirmation: passwordConfirmationController.text,
        gender: 0,
      ),
    );
    response.when(
      success: (response) {
        emit(SignupState.success(response));
      },
      failure: (error) {
        emit(SignupState.error(error: error.apiErrorModel.message ?? " "));
      },
    );
  }
}
