import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/theme/app_colors.dart';
import 'history_event.dart';
import 'history_state.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc() : super(HistoryState.initial()) {
    on<HistoryLoaded>(_onLoaded);
    on<HistoryFilterChanged>(_onFilterChanged);
    on<HistorySearchQueryChanged>(_onSearchQueryChanged);
    on<HistoryRecordingDeleted>(_onRecordingDeleted);
    on<HistoryRefreshed>(_onRefreshed);
  }

  // Mock data - replace with actual repository calls
  final List<Map<String, dynamic>> _mockRecordings = [
    {
      'id': '1',
      'title': 'Team Standup Meeting',
      'duration': '45:23',
      'date': '2 hours ago',
      'emotion': 'Calm',
      'emotionColor': AppColors.cyan,
      'transcriptPreview': 'Discussed project milestones and upcoming deadlines...',
      'tags': ['Meeting', 'Work'],
    },
    {
      'id': '2',
      'title': 'Product Brainstorm Session',
      'duration': '1:23:45',
      'date': '5 hours ago',
      'emotion': 'Excited',
      'emotionColor': AppColors.orange,
      'transcriptPreview': 'Generated multiple ideas for the new feature set...',
      'tags': ['Ideas', 'Work'],
    },
    {
      'id': '3',
      'title': 'Client Call - Q4 Review',
      'duration': '32:15',
      'date': 'Yesterday',
      'emotion': 'Professional',
      'emotionColor': AppColors.purple,
      'transcriptPreview': 'Reviewed quarterly performance and discussed next steps...',
      'tags': ['Meeting', 'Client'],
    },
  ];

  Future<void> _onLoaded(
    HistoryLoaded event,
    Emitter<HistoryState> emit,
  ) async {
    emit(state.copyWith(status: HistoryStatus.loading));

    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));

      emit(state.copyWith(
        status: HistoryStatus.success,
        recordings: _mockRecordings,
        filteredRecordings: _mockRecordings,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HistoryStatus.error,
        error: e.toString(),
      ));
    }
  }

  void _onFilterChanged(
    HistoryFilterChanged event,
    Emitter<HistoryState> emit,
  ) {
    final filtered = _applyFilters(
      recordings: state.recordings,
      filter: event.filter,
      searchQuery: state.searchQuery,
    );

    emit(state.copyWith(
      selectedFilter: event.filter,
      filteredRecordings: filtered,
    ));
  }

  void _onSearchQueryChanged(
    HistorySearchQueryChanged event,
    Emitter<HistoryState> emit,
  ) {
    final filtered = _applyFilters(
      recordings: state.recordings,
      filter: state.selectedFilter,
      searchQuery: event.query,
    );

    emit(state.copyWith(
      searchQuery: event.query,
      filteredRecordings: filtered,
    ));
  }

  void _onRecordingDeleted(
    HistoryRecordingDeleted event,
    Emitter<HistoryState> emit,
  ) {
    final updatedRecordings = state.recordings
        .where((recording) => recording['id'] != event.recordingId)
        .toList();

    final filtered = _applyFilters(
      recordings: updatedRecordings,
      filter: state.selectedFilter,
      searchQuery: state.searchQuery,
    );

    emit(state.copyWith(
      recordings: updatedRecordings,
      filteredRecordings: filtered,
    ));
  }

  Future<void> _onRefreshed(
    HistoryRefreshed event,
    Emitter<HistoryState> emit,
  ) async {
    await _onLoaded(const HistoryLoaded(), emit);
  }

  List<Map<String, dynamic>> _applyFilters({
    required List<Map<String, dynamic>> recordings,
    String? filter,
    required String searchQuery,
  }) {
    var filtered = recordings;

    // Apply filter
    if (filter != null && filter != 'All') {
      filtered = filtered.where((recording) {
        final tags = recording['tags'] as List<String>;
        return tags.contains(filter) || recording['emotion'] == filter;
      }).toList();
    }

    // Apply search
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((recording) {
        final title = recording['title'] as String;
        final transcript = recording['transcriptPreview'] as String;
        return title.toLowerCase().contains(searchQuery.toLowerCase()) ||
            transcript.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    return filtered;
  }
}
