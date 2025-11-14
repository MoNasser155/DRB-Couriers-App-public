import 'package:courier_app/features/profile/presentation/widgets/vehicle_type_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_values.dart';
import '../../../../core/enums/vehicle_type.dart';
import '../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../core/helpers/helper_methods/validators.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/widgets/app_text_button.dart';
import '../../../../core/widgets/custom_input_field.dart';
import '../../../../core/widgets/custom_snakbar.dart';
import '../../../../core/widgets/section_title.dart';

class VehicleInfoBody extends StatefulWidget {
  const VehicleInfoBody({super.key});

  @override
  State<VehicleInfoBody> createState() => _VehicleInfoBodyState();
}

class _VehicleInfoBodyState extends State<VehicleInfoBody> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _makeController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _plateNumberController = TextEditingController();
  final TextEditingController _vinController = TextEditingController();

  VehicleType _selectedVehicleType = VehicleType.car;

  @override
  void initState() {
    super.initState();
    _makeController.text = 'Toyota';
    _modelController.text = 'Camry';
    _yearController.text = '2022';
    _colorController.text = 'Silver';
    _plateNumberController.text = 'ABC-1234';
    _vinController.text = '1HGBH41JXMN109186';
  }

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _colorController.dispose();
    _plateNumberController.dispose();
    _vinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p24,
          vertical: AppPadding.p20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'Vehicle Type'),
              verticalSpace(16),
              VehicleTypeGrid(
                selected: _selectedVehicleType,
                onSelected: (type) {
                  setState(() {
                    _selectedVehicleType = type;
                  });
                },
              ),
              verticalSpace(16),

              const SectionTitle(title: 'Vehicle Details'),
              verticalSpace(16),

              CustomInputField(
                label: 'Make',
                controller: _makeController,
                validator: Validators.validateEmpty,
                hint: 'e.g., Toyota, Honda, Ford',
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Model',
                controller: _modelController,
                validator: Validators.validateEmpty,
                hint: 'e.g., Camry, Civic, F-150',
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Year',
                controller: _yearController,
                validator: Validators.validateEmpty,
                hint: 'e.g., 2022',
                inputType: TextInputType.number,
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Color',
                controller: _colorController,
                validator: Validators.validateEmpty,
                hint: 'e.g., Silver, Black, White',
              ),
              verticalSpace(24),

              const SectionTitle(title: 'Registration Information'),
              verticalSpace(16),

              CustomInputField(
                label: 'Plate Number',
                controller: _plateNumberController,
                validator: Validators.validateEmpty,
                hint: 'e.g., ABC-1234',
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'VIN (Vehicle Identification Number)',
                controller: _vinController,
                validator: Validators.validateEmpty,
                hint: '17-character VIN',
              ),
              verticalSpace(30),

              AppTextButton(
                buttonText: 'Save Changes',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    showSuccessSnackBar(
                      context,
                      'Vehicle information updated successfully',
                    );
                  }
                },
                buttonHeight: 56.h,
                borderRadius: AppRadius.kRadius12,
              ),
              verticalSpace(16),

              AppTextButton(
                buttonText: 'Cancel',
                onPressed: () {
                  Navigator.pop(context);
                },
                buttonHeight: 56.h,
                borderRadius: AppRadius.kRadius12,
                backgroundColor: Colors.transparent,
                borderColor: AppColors.primaryColor,
                textColor: AppColors.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
