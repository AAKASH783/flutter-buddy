import 'package:flutter/material.dart';
import '../validation/buddy_validator.dart';

/// A powerful form builder for Flutter Buddy.
class BuddyForm extends StatefulWidget {
  final List<BuddyFormFieldConfig> fields;
  final Function(Map<String, dynamic>) onSubmit;
  final String submitButtonText;

  const BuddyForm({
    super.key,
    required this.fields,
    required this.onSubmit,
    this.submitButtonText = 'Submit',
  });

  @override
  State<BuddyForm> createState() => _BuddyFormState();
}

class _BuddyFormState extends State<BuddyForm> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> _formData = {};

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          ...widget.fields.map((field) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: field.label,
                  border: const OutlineInputBorder(),
                ),
                obscureText: field.isPassword,
                validator: (value) => field.validator?.validate(value),
                onSaved: (value) => _formData[field.name] = value,
              ),
            );
          }),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  widget.onSubmit(_formData);
                }
              },
              child: Text(widget.submitButtonText),
            ),
          ),
        ],
      ),
    );
  }
}

/// Configuration for a form field.
class BuddyFormFieldConfig {
  final String name;
  final String label;
  final BuddyValidator? validator;
  final bool isPassword;

  BuddyFormFieldConfig({
    required this.name,
    required this.label,
    this.validator,
    this.isPassword = false,
  });
}
