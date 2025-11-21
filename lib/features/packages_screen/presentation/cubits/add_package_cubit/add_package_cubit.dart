import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/models/package_model.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_package_state.dart';

class AddPackageCubit extends Cubit<AddPackageState> {
  AddPackageCubit(this.packageRepo) : super(AddPackageInitial());
  final PackageRepo packageRepo;

  Future<void> addPackage() async {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final userId = user?.userId;
    try {
      emit(AddPackageLoading());
      final firestore = FirebaseFirestore.instance;
      final snapshot = await firestore.collection('packages').get();

      if (snapshot.docs.isEmpty) {
        final samplePackages = [
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Oliver',
              phone: '123456789',
              address: '123 Main St',
            ),
            packageId: 'PKG_1001',
            userId: 'USER_123',
            courierId: userId!,
            deliveryType: 'Standard',
            status: 'pending',
            pickupLocation: {
              'address': '123 Main St',
              'city': 'New York',
              'lat': 40.7128,
              'lng': -74.0060,
            },
            dropOffLocation: {'address': '455 Pine Road', 'city': 'New York'},
            isFragile: true,
            size: 'Large',
            weight: '3.2 kg',
            packageContent: 'Electronics',
            paymentMethod: 'Credit Card',
            paymentId: 'PAY_1001',
            paymentStatus: 'Paid',
            price: 75.0,
            notes: 'Handle with care',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Emma',
              phone: '987654321',
              address: '456 Elm St',
            ),
            packageId: 'PKG_1002',
            userId: 'USER_555',
            courierId: userId,
            deliveryType: 'Express',
            status: 'pending',
            pickupLocation: {'address': '89 Oak Ave', 'city': 'Los Angeles'},
            dropOffLocation: {
              'address': '17 Sunset Blvd',
              'city': 'Los Angeles',
            },
            isFragile: false,
            size: 'Medium',
            weight: '1.2 kg',
            packageContent: 'Clothing',
            paymentMethod: 'Cash on Delivery',
            paymentId: 'PAY_1002',
            paymentStatus: 'Pending',
            price: 45.0,
            notes: 'Leave at front desk',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Liam',
              phone: '111-222-3333',
              address: '789 Pine St, Anytown, USA',
            ),
            packageId: 'PKG_1003',
            userId: 'USER_777',
            courierId: userId,
            deliveryType: 'Same Day',
            status: 'pending',
            pickupLocation: {
              'address': '42 Market St',
              'city': 'San Francisco',
            },
            dropOffLocation: {
              'address': '88 South Park',
              'city': 'San Francisco',
            },
            isFragile: false,
            size: 'Small',
            weight: '0.6 kg',
            packageContent: 'Documents',
            paymentMethod: 'PayPal',
            paymentId: 'PAY_1003',
            paymentStatus: 'Paid',
            price: 18.0,
            notes: 'Urgent delivery',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'John Doe',
              phone: '555-1234',
              address: '123 Main St, Anytown, USA',
            ),
            packageId: 'PKG_1004',
            userId: 'USER_901',
            courierId: userId,
            deliveryType: 'Standard',
            status: 'pending',
            pickupLocation: {'address': '77 Green Road', 'city': 'Seattle'},
            dropOffLocation: {'address': '991 Pine Ave', 'city': 'Seattle'},
            isFragile: true,
            size: 'Medium',
            weight: '1.5 kg',
            packageContent: 'Books',
            paymentMethod: 'Credit Card',
            paymentId: 'PAY_1004',
            paymentStatus: 'Paid',
            price: 25.0,
            notes: 'Keep dry',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Jane Smith',
              phone: '555-5678',
              address: '456 Elm St, Anytown, USA',
            ),
            packageId: 'PKG_1005',
            userId: 'USER_404',
            courierId: userId,
            deliveryType: 'Express',
            status: 'pending',
            pickupLocation: {'address': '11 Kingsway', 'city': 'Chicago'},
            dropOffLocation: {'address': '710 Lake St', 'city': 'Chicago'},
            isFragile: false,
            size: 'Large',
            weight: '4.1 kg',
            packageContent: 'Home appliances',
            paymentMethod: 'Bank Transfer',
            paymentId: 'PAY_1005',
            paymentStatus: 'Paid',
            price: 120.0,
            notes: '',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Michael',
              phone: '777-888-9999',
              address: '789 Pine St, Anytown, USA',
            ),
            packageId: 'PKG_1006',
            userId: 'USER_222',
            courierId: userId,
            deliveryType: 'Standard',
            status: 'pending',
            pickupLocation: {'address': '501 River St', 'city': 'Miami'},
            dropOffLocation: {'address': '78 Coral Dr', 'city': 'Miami'},
            isFragile: true,
            size: 'Small',
            weight: '0.9 kg',
            packageContent: 'Perfume',
            paymentMethod: 'Credit Card',
            paymentId: 'PAY_1006',
            paymentStatus: 'Paid',
            price: 30.0,
            notes: 'Fragile item',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Isabella',
              phone: '444-555-6666',
              address: '789 Pine St, Anytown, USA',
            ),
            packageId: 'PKG_1007',
            userId: 'USER_888',
            courierId: userId,
            deliveryType: 'Same Day',
            status: 'pending',
            pickupLocation: {'address': '70 Elm Street', 'city': 'Houston'},
            dropOffLocation: {'address': '120 Baker St', 'city': 'Houston'},
            isFragile: false,
            size: 'Medium',
            weight: '1.8 kg',
            packageContent: 'Toys',
            paymentMethod: 'Cash',
            paymentId: 'PAY_1007',
            paymentStatus: 'Pending',
            price: 22.0,
            notes: 'Gift wrap',
            createdAt: DateTime.now().toString(),
          ),
          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Emily',
              phone: '333-444-5555',
              address: '901 Pine St, Anytown, USA',
            ),
            packageId: 'PKG_1008',
            userId: 'USER_333',
            courierId: userId,
            deliveryType: 'Express',
            status: 'pending',
            pickupLocation: {'address': '902 Lake View', 'city': 'Boston'},
            dropOffLocation: {'address': '12 Smith Lane', 'city': 'Boston'},
            isFragile: true,
            size: 'Small',
            weight: '1.0 kg',
            packageContent: 'Glassware',
            paymentMethod: 'PayPal',
            paymentId: 'PAY_1008',
            paymentStatus: 'Paid',
            price: 40.0,
            notes: 'Handle with extreme care',
            createdAt: DateTime.now().toString(),
          ),

          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Michael Chen',
              phone: '555-123-7890',
              address: '456 Oak Avenue, Anytown, USA',
            ),
            packageId: 'PKG_1008',
            userId: 'USER_889',
            courierId: 'COURIER_2',
            deliveryType: 'Express',
            status: 'pending',
            pickupLocation: {'address': '25 Market Street', 'city': 'Houston'},
            dropOffLocation: {'address': '88 Sunset Blvd', 'city': 'Houston'},
            isFragile: true,
            size: 'Small',
            weight: '0.5 kg',
            packageContent: 'Electronics',
            paymentMethod: 'Credit Card',
            paymentId: 'PAY_1008',
            paymentStatus: 'Paid',
            price: 35.0,
            notes: 'Handle with care - fragile items',
            createdAt: DateTime.now().toString(),
          ),

          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'Sarah Johnson',
              phone: '666-777-8888',
              address: '321 Maple Drive, Anytown, USA',
            ),
            packageId: 'PKG_1009',
            userId: 'USER_890',
            courierId: 'COURIER_1',
            deliveryType: 'Standard',
            status: 'pending',
            pickupLocation: {'address': '150 Commerce Way', 'city': 'Houston'},
            dropOffLocation: {
              'address': '42 Riverside Road',
              'city': 'Houston',
            },
            isFragile: false,
            size: 'Large',
            weight: '3.2 kg',
            packageContent: 'Books',
            paymentMethod: 'Cash',
            paymentId: 'PAY_1009',
            paymentStatus: 'Pending',
            price: 18.5,
            notes: 'Leave at doorstep if no answer',
            createdAt: DateTime.now().toString(),
          ),

          PackageModel(
            recipientInfo: RecipientInfo(
              name: 'David Martinez',
              phone: '777-888-9999',
              address: '567 Broadway Street, Anytown, USA',
            ),
            packageId: 'PKG_1010',
            userId: 'USER_891',
            courierId: 'COURIER_12',
            deliveryType: 'Same Day',
            status: 'pending',
            pickupLocation: {
              'address': '99 Industrial Park',
              'city': 'Houston',
            },
            dropOffLocation: {'address': '234 Garden Lane', 'city': 'Houston'},
            isFragile: true,
            size: 'Medium',
            weight: '2.0 kg',
            packageContent: 'Glassware',
            paymentMethod: 'Digital Wallet',
            paymentId: 'PAY_1010',
            paymentStatus: 'Paid',
            price: 28.0,
            notes: 'Fragile - contains glass items. Call upon arrival',
            createdAt: DateTime.now().toString(),
          ),
        ];
        for (final package in samplePackages) {
          await packageRepo.addPackage(package);
          emit(AddPackageSuccess(packageEntity: package));
        }
      }
    } catch (e) {
      emit(AddPackageError(message: e.toString()));
    }
  }
}
