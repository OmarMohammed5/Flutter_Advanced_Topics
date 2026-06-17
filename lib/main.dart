import 'package:doc_doc_app/core/di/dependency_injection.dart';
import 'package:doc_doc_app/core/helpers/constants.dart';
import 'package:doc_doc_app/core/helpers/extensions.dart';
import 'package:doc_doc_app/core/helpers/shared_pref_helper.dart';
import 'package:doc_doc_app/core/routing/app_router.dart';
import 'package:doc_doc_app/doc_app.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupGetIt();
  await checkIfLoggedInUser();
  runApp(DocApp(appRouter: AppRouter()));
}

checkIfLoggedInUser() async {
  String? userToken = await SharedPrefHelper.getSecureString(
    SharedPrefKeys.userToken,
  );
  if (!userToken.isNullOrEmpty()) {
    isLoggedInUser = true;
  } else {
    isLoggedInUser = false;
  }
}
