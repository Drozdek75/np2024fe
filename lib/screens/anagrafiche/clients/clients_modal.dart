import 'package:flutter/material.dart';
import 'package:np2026fe/screens/entry.dart';

class ErpClientFormModal extends StatefulWidget {
  final Map<String, String>? initialData;

  const ErpClientFormModal({super.key, this.initialData});

  @override
  State<ErpClientFormModal> createState() => _ErpClientFormModalState();
}

class _ErpClientFormModalState extends State<ErpClientFormModal> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _idController;
  late final TextEditingController _nomeController;
  late final TextEditingController _cognomeController;
  late final TextEditingController _dataCreazioneController;
  late final TextEditingController _indirizzoController;
  late final TextEditingController _aliasController;
  late final TextEditingController _telefonoController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final data = widget.initialData;

    // Precompila con la data odierna (gg/mm/aaaa) se non fornita
    final now = DateTime.now();
    final todayFormatted =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

    _idController = TextEditingController(text: data?['id'] ?? '');
    _nomeController = TextEditingController(text: data?['nome'] ?? '');
    _cognomeController = TextEditingController(text: data?['cognome'] ?? '');
    _dataCreazioneController = TextEditingController(
      text: data?['data_creazione'] ?? todayFormatted,
    );
    _indirizzoController = TextEditingController(text: data?['indirizzo'] ?? '');
    _aliasController = TextEditingController(text: data?['alias'] ?? '');
    _telefonoController = TextEditingController(text: data?['telefono'] ?? '');
    _emailController = TextEditingController(text: data?['email'] ?? '');
  }

  @override
  void dispose() {
    _idController.dispose();
    _nomeController.dispose();
    _cognomeController.dispose();
    _dataCreazioneController.dispose();
    _indirizzoController.dispose();
    _aliasController.dispose();
    _telefonoController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.navBarBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dataCreazioneController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop({
        'id': _idController.text.trim(),
        'nome': _nomeController.text.trim(),
        'cognome': _cognomeController.text.trim(),
        'data_creazione': _dataCreazioneController.text.trim(),
        'indirizzo': _indirizzoController.text.trim(),
        'alias': _aliasController.text.trim(),
        'telefono': _telefonoController.text.trim(),
        'email': _emailController.text.trim(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialData != null;

    return Dialog(
      backgroundColor: AppColors.cardBg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. HEADER BLU ARDESIA STILE NETSUITE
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
                  Row(
                    children: [
                      const Icon(Icons.person_add_alt_1_outlined, color: Colors.white, size: 17),
                      const SizedBox(width: 8),
                      Text(
                        isEditing ? 'Modifica Cliente' : 'Nuovo Cliente',
                        style: const TextStyle(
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

            // 2. CORPO DEL FORM SCORREVOLE
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // RIGA 1: ID + DATA CREAZIONE
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildFieldLabel('ID CLIENTE', requiredField: true),
                                const SizedBox(height: 5),
                                TextFormField(
                                  controller: _idController,
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                                  decoration: _erpInputDecoration('es. CLI-001'),
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty) ? 'Campo obbligatorio' : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildFieldLabel('DATA CREAZIONE', requiredField: true),
                                const SizedBox(height: 5),
                                TextFormField(
                                  controller: _dataCreazioneController,
                                  readOnly: true,
                                  onTap: _pickDate,
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                                  decoration: _erpInputDecoration('gg/mm/aaaa').copyWith(
                                    suffixIcon: const Icon(
                                      Icons.calendar_today_outlined,
                                      size: 15,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // RIGA 2: NOME + COGNOME
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildFieldLabel('NOME', requiredField: true),
                                const SizedBox(height: 5),
                                TextFormField(
                                  controller: _nomeController,
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                                  decoration: _erpInputDecoration('Nome'),
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty) ? 'Inserisci il nome' : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
_buildFieldLabel('COGNOME', requiredField: true),
const SizedBox(height: 5),
TextFormField(
controller: _cognomeController,
style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
decoration: _erpInputDecoration('Cognome'),
validator: (v) =>
(v == null || v.trim().isEmpty) ? 'Inserisci il cognome' : null,
),
],
),
),
],
),
const SizedBox(height: 14),
// RIGA 3: ALIAS
_buildFieldLabel('ALIAS / RAGIONE BREVE'),
const SizedBox(height: 5),
TextFormField(
controller: _aliasController,
style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
decoration: _erpInputDecoration('es. Mario R. / Nome commerciale'),
),
const SizedBox(height: 14),
// RIGA 4: INDIRIZZO
_buildFieldLabel('INDIRIZZO'),
const SizedBox(height: 5),
TextFormField(
controller: _indirizzoController,
style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
decoration: _erpInputDecoration('Via, Civico, CAP, Città (Provincia)'),
),
const SizedBox(height: 14),
// RIGA 5: NUMERO DI TELEFONO + EMAIL
Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
_buildFieldLabel('NUMERO DI TELEFONO'),
const SizedBox(height: 5),
TextFormField(
controller: _telefonoController,
keyboardType: TextInputType.phone,
style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
decoration: _erpInputDecoration('es. +39 333 1234567'),
),
],
),
),
const SizedBox(width: 14),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
_buildFieldLabel('EMAIL'),
const SizedBox(height: 5),
TextFormField(
controller: _emailController,
keyboardType: TextInputType.emailAddress,
style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
decoration: _erpInputDecoration('nome@dominio.it'),
validator: (v) {
if (v != null && v.trim().isNotEmpty && !v.contains('@')) {
return 'Inserisci un email valida';
}
return null;
},
),
],
),
),
],
),
],
),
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