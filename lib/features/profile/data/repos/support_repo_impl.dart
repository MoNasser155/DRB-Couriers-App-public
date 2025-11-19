import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/features/profile/data/repos/support_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/constants/app_collections.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/firebase_failuer.dart';
import '../models/support_ticket_model.dart';

class SupportRepoImpl implements SupportRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failure, String>> createSupportTicket({
    required String userId,
    required String subject,
    required String message,
  }) async {
    try {
      final ticketRef = _firestore.collection(AppCollections.support).doc();
      final ticketId = ticketRef.id;
      final ticket = SupportTicketModel(
        ticketId: ticketId,
        userId: userId,
        ticketSubject: subject,
        message: message,
        isResolved: false,
        createdAt: DateTime.now().toUtc().toString(),
      );
      await ticketRef.set(ticket.toFireStore());

      return Right(ticketId);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, List<SupportTicketModel>>> getUserTickets({
    required String userId,
  }) async {
    try {
      final querySnapshot =
          await _firestore
              .collection(AppCollections.support)
              .where('userId', isEqualTo: userId)
              .get();
      final tickets =
          querySnapshot.docs.map((doc) {
            return SupportTicketModel.fromFireStore(doc.data());
          }).toList();

      tickets.sort((a, b) {
        final aDate = DateTime.tryParse(a.createdAt ?? '') ?? DateTime.now();
        final bDate = DateTime.tryParse(b.createdAt ?? '') ?? DateTime.now();
        return bDate.compareTo(aDate);
      });
      return Right(tickets);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, SupportTicketModel>> getTicketById({
    required String ticketId,
  }) async {
    try {
      final docSnapshot =
          await _firestore
              .collection(AppCollections.support)
              .doc(ticketId)
              .get();

      if (!docSnapshot.exists) {
        return Left(
          FirebaseFailure(
            code: 'TICKET_NOT_FOUND',
            message: 'Support ticket not found',
          ),
        );
      }

      final ticket = SupportTicketModel.fromFireStore(docSnapshot.data()!);
      return Right(ticket);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> addMessageToTicket({
    required String ticketId,
    required String message,
  }) async {
    try {
      await _firestore.collection(AppCollections.support).doc(ticketId).update({
        'message': message,
      });

      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }
}
