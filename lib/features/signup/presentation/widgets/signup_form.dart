import 'package:faym/cores/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SignupForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController usernameController;
  final TextEditingController instagramController;
  final TextEditingController youtubeController;

  final DateTime? dob;
  final String? gender;

  final VoidCallback onDobTap;
  final ValueChanged<String?> onGenderChanged;
  final VoidCallback onFormChanged;

  const SignupForm({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.usernameController,
    required this.instagramController,
    required this.youtubeController,
    required this.dob,
    required this.gender,
    required this.onDobTap,
    required this.onGenderChanged,
    required this.onFormChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      onChanged: onFormChanged,
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Personal Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: fullNameController,
            decoration: const InputDecoration(labelText: 'Full Name'),
            validator: Validators.notEmpty,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: usernameController,
            decoration: const InputDecoration(labelText: 'Username'),
            validator: Validators.username,
          ),
          const SizedBox(height: 12),

          ListTile(
            title: Text(
              dob == null
                  ? 'Select Date of Birth'
                  : DateFormat.yMMMd().format(dob!),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: onDobTap,
          ),
          if (Validators.age(dob) != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                Validators.age(dob)!,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: gender,
            decoration: const InputDecoration(labelText: 'Gender'),
            items: const [
              DropdownMenuItem(value: 'Male', child: Text('Male')),
              DropdownMenuItem(value: 'Female', child: Text('Female')),
              DropdownMenuItem(value: 'Other', child: Text('Other')),
            ],
            onChanged: onGenderChanged,
            validator: (value) => value == null ? 'Please select gender' : null,
          ),

          const SizedBox(height: 12),
          TextFormField(
            controller: instagramController,
            decoration: const InputDecoration(labelText: 'Instagram Username'),
            validator: Validators.notEmpty,
          ),

          const SizedBox(height: 12),
          TextFormField(
            controller: youtubeController,
            decoration: const InputDecoration(
              labelText: 'YouTube Channel Username',
            ),
            validator: Validators.notEmpty,
          ),
        ],
      ),
    );
  }
}
