import 'package:flutter/material.dart';
import 'package:courier_app/core/enums/vehicle_type.dart';
import 'package:courier_app/features/profile/presentation/edit_vehicle/presentation/widgets/vehicle_type_card.dart';

class VehicleTypeGrid extends StatelessWidget {
  final VehicleType selected;
  final ValueChanged<VehicleType> onSelected;
  final double spacing;
  final double childAspectRatio;

  const VehicleTypeGrid({
    super.key,
    required this.selected,
    required this.onSelected,
    this.spacing = 10.0,
    this.childAspectRatio = 1.53,
  });

  @override
  Widget build(BuildContext context) {
    final types = <VehicleType>[
      VehicleType.motorcycle,
      VehicleType.car,
      VehicleType.van,
      VehicleType.truck,
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: types.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) {
        final type = types[index];
        return VehicleTypeCard(
          vehicleType: type,
          isSelected: selected == type,
          onTap: () => onSelected(type),
        );
      },
    );
  }
}
