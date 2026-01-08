# BLoC State Management Implementation

## Overview

I've implemented the **BLoC (Business Logic Component)** pattern using `flutter_bloc` for state management across all screens in the Sonic AI app.

## 🏗️ Architecture

### BLoC Structure

```
lib/presentation/bloc/
├── splash/
│   ├── splash_event.dart
│   ├── splash_state.dart
│   └── splash_bloc.dart
├── onboarding/
│   ├── onboarding_event.dart
│   ├── onboarding_state.dart
│   └── onboarding_bloc.dart
├── permission/
│   ├── permission_event.dart
│   ├── permission_state.dart
│   └── permission_bloc.dart
├── recording/
│   ├── recording_event.dart
│   ├── recording_state.dart
│   └── recording_bloc.dart
└── history/
    ├── history_event.dart
    ├── history_state.dart
    └── history_bloc.dart
```

## 📦 BLoCs Implemented

### 1. **SplashBloc**
Manages the splash screen loading state and navigation logic.

**Events:**
- `SplashStarted` - Initiates the splash sequence
- `SplashProgressUpdated` - Updates loading progress

**States:**
- `SplashInitial` - Initial state
- `SplashLoading(progress)` - Loading with progress (0.0 - 1.0)
- `SplashComplete(hasCompletedOnboarding)` - Determines next route

**Features:**
- Simulates loading with progress updates (0.3 → 0.7 → 1.0)
- Checks onboarding completion status
- Auto-navigates to appropriate screen

### 2. **OnboardingBloc**
Handles onboarding page navigation and completion.

**Events:**
- `OnboardingPageChanged(page)` - Page index changed
- `OnboardingCompleted` - User completed onboarding
- `OnboardingSkipped` - User skipped onboarding

**States:**
- `OnboardingInitial` - Initial state
- `OnboardingInProgress(currentPage, totalPages)` - Viewing pages
- `OnboardingComplete` - Onboarding finished
- `OnboardingError(message)` - Error occurred

**Features:**
- Tracks current page and total pages
- `isLastPage` computed property
- Saves completion status via use case

### 3. **PermissionBloc**
Manages microphone permission requests and states.

**Events:**
- `PermissionRequested` - Request microphone permission
- `PermissionChecked` - Check current permission status
- `PermissionSkipped` - User skipped permission

**States:**
- `PermissionInitial` - Initial state
- `PermissionRequesting` - Requesting permission
- `PermissionGranted` - Permission granted
- `PermissionDenied` - Permission denied
- `PermissionPermanentlyDenied` - Needs settings
- `PermissionSkippedState` - User skipped
- `PermissionError(message)` - Error occurred

**Features:**
- Uses `permission_handler` package
- Handles all permission states
- Detects permanently denied status

### 4. **RecordingBloc**
Controls audio recording state and features.

**Events:**
- `RecordingStarted` - Start recording
- `RecordingPaused` - Pause recording
- `RecordingResumed` - Resume recording
- `RecordingStopped` - Stop recording
- `RecordingBookmarkAdded` - Add bookmark
- `RecordingTimerTicked(duration)` - Timer update
- `RecordingTranscriptionUpdated(text)` - New transcription

**States:**
- Single `RecordingState` with:
  - `status` (idle, recording, paused, stopped)
  - `duration` - Current recording duration
  - `transcription` - Real-time transcription text
  - `bookmarks` - List of bookmarked timestamps
  - `error` - Error message if any

**Features:**
- Auto-updating timer when recording
- Bookmark management
- Real-time transcription support
- Proper cleanup on dispose

### 5. **HistoryBloc**
Manages recordings list, filtering, and search.

**Events:**
- `HistoryLoaded` - Load recordings
- `HistoryFilterChanged(filter)` - Apply filter
- `HistorySearchQueryChanged(query)` - Search recordings
- `HistoryRecordingDeleted(id)` - Delete recording
- `HistoryRefreshed` - Refresh list

**States:**
- Single `HistoryState` with:
  - `status` (initial, loading, success, error)
  - `recordings` - All recordings
  - `filteredRecordings` - Filtered results
  - `selectedFilter` - Current filter
  - `searchQuery` - Search text
  - `error` - Error message

**Features:**
- Mock data (ready for repository integration)
- Combined filtering and search
- Supports multiple filter types
- Optimized filtered list computation

## 🎯 Usage Examples

### SplashBloc Example

```dart
BlocProvider(
  create: (_) => getIt<SplashBloc>()..add(const SplashStarted()),
  child: BlocListener<SplashBloc, SplashState>(
    listener: (context, state) {
      if (state is SplashComplete) {
        if (state.hasCompletedOnboarding) {
          context.go('/home');
        } else {
          context.go('/onboarding');
        }
      }
    },
    child: SplashView(),
  ),
)
```

### OnboardingBloc Example

```dart
BlocProvider(
  create: (_) => getIt<OnboardingBloc>(),
  child: BlocBuilder<OnboardingBloc, OnboardingState>(
    builder: (context, state) {
      if (state is OnboardingInProgress) {
        return PageView(
          onPageChanged: (page) {
            context.read<OnboardingBloc>().add(
              OnboardingPageChanged(page),
            );
          },
          // ... pages
        );
      }
      return Container();
    },
  ),
)
```

### RecordingBloc Example

```dart
BlocProvider(
  create: (_) => getIt<RecordingBloc>()..add(const RecordingStarted()),
  child: BlocBuilder<RecordingBloc, RecordingState>(
    builder: (context, state) {
      return Column(
        children: [
          Text(formatDuration(state.duration)),
          if (state.isRecording)
            ElevatedButton(
              onPressed: () => context.read<RecordingBloc>().add(
                const RecordingPaused(),
              ),
              child: Text('Pause'),
            ),
        ],
      );
    },
  ),
)
```

### HistoryBloc Example

```dart
BlocProvider(
  create: (_) => getIt<HistoryBloc>()..add(const HistoryLoaded()),
  child: BlocBuilder<HistoryBloc, HistoryState>(
    builder: (context, state) {
      if (state.status == HistoryStatus.loading) {
        return CircularProgressIndicator();
      }

      return ListView.builder(
        itemCount: state.filteredRecordings.length,
        itemBuilder: (context, index) {
          final recording = state.filteredRecordings[index];
          return RecordingCard(recording: recording);
        },
      );
    },
  ),
)
```

## ✅ Benefits

1. **Separation of Concerns**
   - UI logic separated from business logic
   - Easy to test business logic independently
   - Clean and maintainable code

2. **Reactive UI**
   - UI automatically updates when state changes
   - No manual state management needed
   - Predictable state flow

3. **Testability**
   - BLoCs can be unit tested
   - Mock events and verify state changes
   - No UI dependencies in tests

4. **Scalability**
   - Easy to add new features
   - Clear structure for new screens
   - Reusable business logic

5. **Debugging**
   - BlocObserver for global state monitoring
   - Easy to track state transitions
   - Clear event flow

## 🔧 Dependency Injection

All BLoCs are registered with GetIt using Injectable:

```dart
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final CheckOnboardingStatus checkOnboardingStatus;

  SplashBloc(this.checkOnboardingStatus) : super(const SplashInitial());
}
```

Access BLoCs using:
```dart
getIt<SplashBloc>()
getIt<OnboardingBloc>()
getIt<PermissionBloc>()
getIt<RecordingBloc>()
getIt<HistoryBloc>()
```

## 📝 Next Steps

To fully integrate BLoCs into screens:

1. **Update Onboarding Screen** - Use `OnboardingBloc`
2. **Update Permission Screen** - Use `PermissionBloc`
3. **Update Recording Screen** - Use `RecordingBloc`
4. **Update History Screen** - Use `HistoryBloc`
5. **Add BlocObserver** - Global state monitoring
6. **Write BLoC Tests** - Unit test each BLoC

## 🧪 Testing BLoCs

Example test:

```dart
group('SplashBloc', () {
  late SplashBloc splashBloc;
  late MockCheckOnboardingStatus mockCheckOnboardingStatus;

  setUp(() {
    mockCheckOnboardingStatus = MockCheckOnboardingStatus();
    splashBloc = SplashBloc(mockCheckOnboardingStatus);
  });

  test('emits [SplashLoading, SplashComplete] when started', () {
    when(() => mockCheckOnboardingStatus(any()))
        .thenAnswer((_) async => Right(false));

    expectLater(
      splashBloc.stream,
      emitsInOrder([
        isA<SplashLoading>(),
        isA<SplashComplete>(),
      ]),
    );

    splashBloc.add(const SplashStarted());
  });
});
```

## 📚 Resources

- [flutter_bloc Documentation](https://bloclibrary.dev)
- [BLoC Pattern](https://www.didierboelens.com/2018/08/reactive-programming-streams-bloc/)
- [Clean Architecture with BLoC](https://resocoder.com/flutter-clean-architecture-tdd/)

---

**Status**: ✅ All BLoCs implemented and registered with DI
**Ready For**: Screen integration and testing
