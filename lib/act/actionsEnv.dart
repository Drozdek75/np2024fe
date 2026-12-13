import 'package:flutter/material.dart';
import 'package:np2026fe/screens/anagrafiche/clients/clients_modal.dart';
import 'package:np2026fe/screens/anagrafiche/typeAll/typeP.dart';

class ActionEnv {

  static Future<Map<String, String>?> showErpRecordModal(
    BuildContext context, {
    Map<String, String>? initialData,
  }) {
    return showDialog<Map<String, String>>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ErpRecordFormModal(),
    );
  }

  static Future<Map<String, String>?> showErpClientModal(
    BuildContext context, {
    Map<String, String>? initialData,
  }) {
    return showDialog<Map<String, String>>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ErpClientFormModal(initialData: initialData),
    );
  }
}