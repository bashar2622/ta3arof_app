import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart'; // For Avatar Image Picking
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart'; // Custom button widget (your own widget)

class ProfileUpdateScreen extends StatefulWidget {
  final ProfileModel data;
  final ProfileBloc bloc;
  const ProfileUpdateScreen({
    super.key,
    required this.data,
    required this.bloc,
  });

  @override
  _ProfileUpdateScreenState createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  final _formKey = GlobalKey<FormState>();
  String? name, bio, gender;
  DateTime? birthdate;
  XFile? avatar;
  List<String> selectedInterests = [];

  final List<String> genderOptions = ['ذكر', 'أنثى', 'آخر'];
  final List<String> interestsOptions = [
    'الرياضة',
    'الموسيقى',
    'التكنولوجيا',
    'السفر',
  ];

  // Initialize Image Picker
  final ImagePicker _picker = ImagePicker();
  DateTime? _selectedDate;

  // Method to pick avatar image
  Future<void> _pickAvatar() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        avatar = pickedFile;
      });
    }
  }

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  // Method to validate and submit the form
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();

      // Construct the updated ProfileUpdateEntity
      final updatedProfile = ProfileUpdateEntity(
        avatar:
            avatar?.path ??
            widget.data.avatar, // Keep old avatar if not updated
        name: name ?? widget.data.name,
        bio: bio ?? widget.data.bio,
        gender: gender ?? widget.data.gender,
        birthdate: _selectedDate!, //?? widget.data.birthdate,
      );

      widget.bloc.add(UpdatePersonalInfoEvent(updatedProfile));
      print('Form Submitted');
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.data.birthdate;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final scale = context.appScale;
    return Scaffold(
      appBar: AppBar(title: Text('تحديث الملف الشخصي')),
      body: BlocProvider.value(
        value: widget.bloc,
        child: BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.updateStatus == UpdateStatus.loading) {
              LoadingDialog.show(context);
            }
            if (state.updateStatus != UpdateStatus.loading) {
              LoadingDialog.hide(context);
            }
            if (state.errorMessage != null) {
              AppAlerts.showMyToast(context, state.errorMessage!, true);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar Image
                    GestureDetector(
                      onTap: _pickAvatar,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: avatar == null
                            ? NetworkImage(EndPoint.images + widget.data.avatar)
                            : FileImage(File(avatar!.path)),
                        // child: avatar == null
                        //     ?
                        //     : Icon(Icons.add_a_photo, size: 30),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Name Field
                    TextFormField(
                      initialValue: widget.data.name,
                      decoration: InputDecoration(labelText: 'الاسم'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال اسمك';
                        }
                        return null;
                      },
                      onSaved: (value) => name = value,
                    ),
                    SizedBox(height: 20),

                    // Birthdate Field
                    InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(scale.radius(15)),
                      child: Container(
                        padding: EdgeInsets.all(scale.space(16)),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(scale.radius(15)),
                          border: Border.all(
                            color: theme.primaryColor.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: theme.primaryColor,
                            ),
                            SizedBox(width: scale.space(12)),
                            Text(
                              "${_selectedDate!.toLocal()}".split(' ')[0],
                              style: TextStyle(
                                color: _selectedDate == null
                                    ? Colors.black38
                                    : Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Gender Field
                    // Gender Field
                    DropdownButtonFormField<String>(
                      value: genderOptions.contains(gender)
                          ? gender
                          : genderOptions[0], // Default to first option if gender is null or invalid
                      decoration: InputDecoration(labelText: 'الجنس'),
                      items: genderOptions.map((gender) {
                        return DropdownMenuItem<String>(
                          value: gender,
                          child: Text(gender),
                        );
                      }).toList(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى اختيار الجنس';
                        }
                        return null;
                      },
                      onChanged: (value) => setState(() {
                        gender = value;
                      }),
                    ),

                    SizedBox(height: 20),

                    // Bio Field
                    TextFormField(
                      initialValue: widget.data.bio,
                      maxLines: 3,
                      decoration: InputDecoration(labelText: 'عن نفسك'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال نبذة عنك';
                        }
                        return null;
                      },
                      onSaved: (value) => bio = value,
                    ),
                    SizedBox(height: 20),
                    SizedBox(height: 20),
                    // Submit Button
                    CustomButton(
                      label: 'تحديث الملف الشخصي',
                      onPressed: _submitForm,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
