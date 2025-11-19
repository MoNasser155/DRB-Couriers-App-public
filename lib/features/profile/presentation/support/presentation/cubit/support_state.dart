part of 'support_cubit.dart';

abstract class SupportState {}

class SupportInitial extends SupportState {}

class SupportLoading extends SupportState {}

class SupportTicketsLoaded extends SupportState {
  final List<SupportTicketModel> tickets;

  SupportTicketsLoaded({required this.tickets});
}

class SupportCreatingTicket extends SupportState {}

class SupportTicketCreated extends SupportState {
  final String message;
  final String ticketId;

  SupportTicketCreated({required this.message, required this.ticketId});
}

class SupportLoadingTicket extends SupportState {}

class SupportTicketDetailLoaded extends SupportState {
  final SupportTicketModel ticket;

  SupportTicketDetailLoaded({required this.ticket});
}

class SupportUpdatingTicket extends SupportState {}

class SupportTicketUpdated extends SupportState {
  final String message;

  SupportTicketUpdated({required this.message});
}

class SupportError extends SupportState {
  final String message;

  SupportError({required this.message});
}
