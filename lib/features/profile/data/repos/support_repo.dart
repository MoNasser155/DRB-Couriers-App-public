import 'package:courier_app/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../models/support_ticket_model.dart';

abstract class SupportRepo {
  Future<Either<Failure, String>> createSupportTicket({
    required String userId,
    required String subject,
    required String message,
  });

  Future<Either<Failure, List<SupportTicketModel>>> getUserTickets({
    required String userId,
  });

  Future<Either<Failure, SupportTicketModel>> getTicketById({
    required String ticketId,
  });

  Future<Either<Failure, void>> addMessageToTicket({
    required String ticketId,
    required String message,
  });
}
