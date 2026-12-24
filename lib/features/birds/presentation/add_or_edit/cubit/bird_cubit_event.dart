import 'package:birdbreeder/features/finances/price_booking/price_booking_question.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_cubit_event.freezed.dart';

@freezed
class BirdCubitEvent with _$BirdCubitEvent {
  const factory BirdCubitEvent.deleted() = BirdCubitEventDeleted;

  /// The bird was saved; [questions] ask whether to book its prices.
  const factory BirdCubitEvent.saved({
    @Default(<PriceBookingQuestion>[]) List<PriceBookingQuestion> questions,
  }) = BirdCubitEventSaved;

  const factory BirdCubitEvent.duplicated() = BirdCubitEventDuplicated;
  const factory BirdCubitEvent.error() = BirdCubitEventError;
}
