import 'package:flutter/material.dart';
import 'package:np2026fe/screens/entry.dart';


class ErpRecordFormModal extends StatefulWidget {
  const ErpRecordFormModal({super.key});

  @override
  State<ErpRecordFormModal> createState() => _ErpRecordFormModalState();
}

class _ErpRecordFormModalState extends State<ErpRecordFormModal> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop({
        'id': _idController.text.trim(),
        'nome': _nameController.text.trim(),
        'descrizione': _descriptionController.text.trim(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.cardBg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. BARRA SUPERIORE BLU ARDESIA STILE NETSUITE
            Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: const BoxDecoration(
                color: AppColors.navBarBlue,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(2),
                  topRight: Radius.circular(2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.edit_note_rounded, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Nuovo Record',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, color: Colors.white70, size: 17),
                  ),
                ],
              ),
            ),

            // 2. CORPO DEL FORM
            Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Campo ID
                    _buildFieldLabel('ID', requiredField: true),
                    const SizedBox(height: 5),
                    TextFormField(
                      controller: _idController,
                      style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                      decoration: _erpInputDecoration('es. REC-001'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Inserisci un ID valido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),

                    // Campo Nome
                    _buildFieldLabel('NOME', requiredField: true),
                    const SizedBox(height: 5),
                    TextFormField(
                      controller: _nameController,
                      style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                      decoration: _erpInputDecoration('Inserisci il nome'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Il campo Nome è obbligatorio';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),

                    // Campo Descrizione
                    _buildFieldLabel('DESCRIZIONE'),
                    const SizedBox(height: 5),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                      decoration: _erpInputDecoration('Aggiungi eventuali note o dettagli...'),
                    ),
                  ],
                ),
              ),
            ),

            // 3. FOOTER CON PULSANTI CANCELLA E SALVA
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: const BoxDecoration(
                color: AppColors.canvasBg,
                border: Border(top: BorderSide(color: AppColors.border, width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Pulsante Cancella
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: AppColors.border),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                    ),
                    child: const Text(
                      'Cancella',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Pulsante Salva
                  ElevatedButton(
                    onPressed: _handleSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.linkBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                    ),
                    child: const Text(
                      'Salva',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String text, {bool requiredField = false}) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        if (requiredField)
          const Text(
            ' *',
            style: TextStyle(color: AppColors.kpiRed, fontWeight: FontWeight.bold, fontSize: 11),
          ),
      ],
    );
  }

  InputDecoration _erpInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: AppColors.linkBlue, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: AppColors.kpiRed),
      ),
    );
  }
}