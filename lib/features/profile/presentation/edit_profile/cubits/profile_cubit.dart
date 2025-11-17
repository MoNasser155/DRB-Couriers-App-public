import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di/services_locator.dart';
import '../../../../../core/widgets/custom_snakbar.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/base_extensions/context/navigation.dart';
import '../../../../auth/data/models/user_model.dart';
import '../../../../auth/data/repos/auth_repo.dart';
import '../../../data/models/update_profile_params.dart';
import '../../../data/repos/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  final _profileRepo = sl<ProfileRepo>();
  final _authRepo = sl<AuthRepo>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String? selectedImagePath;

  void setImagePath(String? path) {
    selectedImagePath = path;
  }

  Future<void> loadUserProfile() async {
    emit(ProfileLoading());

    var cachedUser = _profileRepo.getCachedUser();

    // If no cached user, try to get current user from Firebase Auth and fetch from Firestore
    if (cachedUser == null) {
      final authUser = _authRepo.getCurrentUser();
      if (authUser != null) {
        cachedUser = authUser;
      } else {
        final firebaseUser = _authRepo.getCurrentFirebaseUser();
        if (firebaseUser != null) {
          final result = await _profileRepo.getUserProfile(
            userId: firebaseUser.uid,
          );
          result.fold(
            (failure) => emit(ProfileError(message: failure.message)),
            (user) {
              _fillControllers(user);
              emit(ProfileLoaded(user: user));
            },
          );
          return;
        }
        emit(ProfileError(message: 'No user data found'));
        return;
      }
    }

    _fillControllers(cachedUser);
    emit(ProfileLoaded(user: cachedUser));

    final result = await _profileRepo.getUserProfile(
      userId: cachedUser.userId!,
    );

    result.fold((failure) => emit(ProfileLoaded(user: cachedUser!)), (user) {
      _fillControllers(user);
      emit(ProfileLoaded(user: user));
    });
  }

  void _fillControllers(UserModel user) {
    final nameParts = (user.username ?? '').split(' ');
    firstNameController.text = nameParts.isNotEmpty ? nameParts[0] : '';
    lastNameController.text =
        nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';
    emailController.text = user.email ?? '';
    phoneController.text = user.phone ?? '';
  }

  Future<void> updateProfile(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    final user = _profileRepo.getCachedUser();
    if (user?.userId == null) {
      _showError(context, 'User not found');
      return;
    }

    emit(ProfileUpdating());

    final params = UpdateProfileParams(
      userId: user!.userId!,
      username: '${firstNameController.text} ${lastNameController.text}',
      email: emailController.text,
      phone: phoneController.text,
      imageUrl: selectedImagePath ?? user.imageUrl,
    );

    final result = await _profileRepo.updateProfile(params: params);

    result.fold(
      (failure) => _showError(context, failure.message),
      (_) => _refreshAndNavigateBack(context, user.userId!),
    );
  }

  Future<void> _refreshAndNavigateBack(
    BuildContext context,
    String userId,
  ) async {
    final result = await _profileRepo.getUserProfile(userId: userId);

    result.fold(
      (failure) => _showError(context, 'Updated but failed to refresh'),
      (updatedUser) {
        _fillControllers(updatedUser);
        emit(
          ProfileUpdateSuccess(
            message: 'Profile updated successfully',
            user: updatedUser,
          ),
        );

        if (context.mounted) {
          showSuccessSnackBar(context, 'Profile updated successfully');
          Navigator.pop(context, true);
        }
      },
    );
  }

  void _showError(BuildContext context, String message) {
    emit(ProfileError(message: message));
    if (context.mounted) {
      showErrorSnackBar(context, message);
    }
  }

  Future<void> logout(BuildContext context) async {
    emit(ProfileLoading());

    final result = await _authRepo.logout();

    result.fold(
      (failure) {
        emit(ProfileError(message: failure.message));
        if (context.mounted) {
          showErrorSnackBar(context, failure.message);
        }
      },
      (_) {
        if (context.mounted) {
          context.pushNamedAndRemoveUntil(
            Routes.loginScreen,
            predicate: (_) => false,
          );
        }
      },
    );
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    return super.close();
  }
}
