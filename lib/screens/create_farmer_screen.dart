import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import '../services/farmer_service.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';

class CreateFarmerScreen extends StatefulWidget {
  const CreateFarmerScreen({super.key});

  @override
  State<CreateFarmerScreen> createState() => _CreateFarmerScreenState();
}

class _CreateFarmerScreenState extends State<CreateFarmerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierCtrl = TextEditingController();
  final _firstnameCtrl = TextEditingController();
  final _lastnameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _creditLimitCtrl = TextEditingController();
  bool _isLoading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await FarmerService.create({
        'identifier': _identifierCtrl.text,
        'firstname': _firstnameCtrl.text,
        'lastname': _lastnameCtrl.text,
        'phone': _phoneCtrl.text,
        'credit_limit': int.parse(_creditLimitCtrl.text),
      });
      if (mounted) {
        Fluttertoast.showToast(msg: 'Agriculteur créé avec succès');
        //context.go('/home');
        context.pop();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Erreur lors de la création');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: const Icon(Icons.arrow_back)),
          title: const Text('Nouvel agriculteur')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              InputField(
                controller: _identifierCtrl,
                label: 'Identifiant (carte)',
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(
                height: 16,
              ),
              InputField(
                controller: _firstnameCtrl,
                label: 'Prénom',
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(
                height: 16,
              ),
              InputField(
                controller: _lastnameCtrl,
                label: 'Nom',
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(
                height: 16,
              ),
              InputField(
                controller: _phoneCtrl,
                label: 'Téléphone',
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(
                height: 16,
              ),
              InputField(
                controller: _creditLimitCtrl,
                label: 'Limite de crédit (FCFA)',
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                onPressed: _isLoading ? null : _submit,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
