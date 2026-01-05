import 'package:flutter/material.dart';

void showSnackBar({required BuildContext context, required String mensagem}) {
  SnackBar snackBar = SnackBar(content: Text(mensagem));

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
