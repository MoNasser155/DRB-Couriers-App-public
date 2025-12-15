import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/widgets/custom_snakbar.dart';
import '../../../../../auth/data/repos/auth_repo.dart';
import '../../../../data/models/support_ticket_model.dart';
import '../../../../data/repos/profile_repo.dart';
import '../../../../data/repos/support_repo.dart';

part 'support_state.dart';

class SupportCubit extends Cubit<SupportState> {
  SupportCubit() : super(SupportInitial());

  static SupportCubit get(BuildContext context) => BlocProvider.of(context);

  final _supportRepo = sl<SupportRepo>();
  final _profileRepo = sl<ProfileRepo>();
  final _authRepo = sl<AuthRepo>();

  final subjectController = TextEditingController();
  final messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  List<SupportTicketModel> tickets = [];

  Future<String?> _getUserId() async {
    var userId = _profileRepo.getCachedUser()?.userId;
    if (userId != null) return userId;

    userId = _authRepo.getCurrentUser()?.userId;
    if (userId != null) return userId;

    final firebaseUser = _authRepo.getCurrentFirebaseUser();
    if (firebaseUser != null) {
      final profileResult = await _profileRepo.getUserProfile(
        userId: firebaseUser.uid,
      );
      return profileResult.fold(
        (failure) => null,
        (fetchedUser) => fetchedUser.userId,
      );
    }
    return null;
  }

  Future<void> loadUserTickets() async {
    try {
      emit(SupportLoading());

      final userId = await _getUserId();

      if (userId == null) {
        emit(SupportError(message: 'User not found. Please login again.'));
        return;
      }

      final result = await _supportRepo.getUserTickets(userId: userId);

      result.fold(
        (failure) {
          emit(SupportError(message: failure.message));
        },
        (loadedTickets) {
          tickets = loadedTickets;
          emit(SupportTicketsLoaded(tickets: loadedTickets));
        },
      );
    } catch (e) {
      emit(
        SupportError(message: 'An unexpected error occurred: ${e.toString()}'),
      );
    }
  }

  Future<void> createTicket(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    emit(SupportCreatingTicket());

    final userId = await _getUserId();

    if (userId == null) {
      if (context.mounted) {
        _showError(context, 'User not found. Please login again.');
      }

      return;
    }

    final result = await _supportRepo.createSupportTicket(
      userId: userId,
      subject: subjectController.text.trim(),
      message: messageController.text.trim(),
    );

    result.fold((failure) => _showError(context, failure.message), (ticketId) {
      emit(
        SupportTicketCreated(
          message: 'Support ticket created successfully',
          ticketId: ticketId,
        ),
      );

      if (context.mounted) {
        showSuccessSnackBar(context, 'Support ticket created successfully');
        subjectController.clear();
        messageController.clear();
        // Reload tickets after creating a new one
        loadUserTickets();
      }
    });
  }

  Future<void> updateTicketMessage({
    required String ticketId,
    required String newMessage,
    required BuildContext context,
  }) async {
    emit(SupportUpdatingTicket());

    final result = await _supportRepo.addMessageToTicket(
      ticketId: ticketId,
      message: newMessage,
    );

    result.fold((failure) => _showError(context, failure.message), (_) {
      emit(SupportTicketUpdated(message: 'Message sent successfully'));
      if (context.mounted) {
        showSuccessSnackBar(context, 'Message sent successfully');
        loadUserTickets();
      }
    });
  }

  Future<void> getTicketById({
    required String ticketId,
    required BuildContext context,
  }) async {
    emit(SupportLoadingTicket());

    final result = await _supportRepo.getTicketById(ticketId: ticketId);

    result.fold((failure) => _showError(context, failure.message), (ticket) {
      emit(SupportTicketDetailLoaded(ticket: ticket));
    });
  }

  void _showError(BuildContext context, String message) {
    emit(SupportError(message: message));
    if (context.mounted) {
      showErrorSnackBar(context, message);
    }
  }

  @override
  Future<void> close() {
    subjectController.dispose();
    messageController.dispose();
    return super.close();
  }
}
