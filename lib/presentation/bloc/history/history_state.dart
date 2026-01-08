import 'package:equatable/equatable.dart';

enum HistoryStatus { initial, loading, success, error }

class HistoryState extends Equatable {
  final HistoryStatus status;
  final List<Map<String, dynamic>> recordings;
  final List<Map<String, dynamic>> filteredRecordings;
  final String? selectedFilter;
  final String searchQuery;
  final String? error;

  const HistoryState({
    required this.status,
    required this.recordings,
    required this.filteredRecordings,
    this.selectedFilter,
    required this.searchQuery,
    this.error,
  });

  factory HistoryState.initial() {
    return const HistoryState(
      status: HistoryStatus.initial,
      recordings: [],
      filteredRecordings: [],
      searchQuery: '',
    );
  }

  HistoryState copyWith({
    HistoryStatus? status,
    List<Map<String, dynamic>>? recordings,
    List<Map<String, dynamic>>? filteredRecordings,
    String? selectedFilter,
    String? searchQuery,
    String? error,
  }) {
    return HistoryState(
      status: status ?? this.status,
      recordings: recordings ?? this.recordings,
      filteredRecordings: filteredRecordings ?? this.filteredRecordings,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        status,
        recordings,
        filteredRecordings,
        selectedFilter,
        searchQuery,
        error,
      ];
}
