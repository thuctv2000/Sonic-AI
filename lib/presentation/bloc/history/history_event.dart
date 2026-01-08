import 'package:equatable/equatable.dart';

abstract class HistoryEvent extends Equatable {
  const HistoryEvent();

  @override
  List<Object?> get props => [];
}

class HistoryLoaded extends HistoryEvent {
  const HistoryLoaded();
}

class HistoryFilterChanged extends HistoryEvent {
  final String? filter;

  const HistoryFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}

class HistorySearchQueryChanged extends HistoryEvent {
  final String query;

  const HistorySearchQueryChanged(this.query);

  @override
  List<Object> get props => [query];
}

class HistoryRecordingDeleted extends HistoryEvent {
  final String recordingId;

  const HistoryRecordingDeleted(this.recordingId);

  @override
  List<Object> get props => [recordingId];
}

class HistoryRefreshed extends HistoryEvent {
  const HistoryRefreshed();
}
