// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/datasources/local_data_source.dart' as _i1041;
import '../../data/repositories/app_repository_impl.dart' as _i45;
import '../../data/repositories/audio_file_repository_impl.dart' as _i247;
import '../../data/repositories/recording_repository_impl.dart' as _i524;
import '../../data/repositories/theme_repository_impl.dart' as _i858;
import '../../data/services/speech_service_impl.dart' as _i459;
import '../../domain/repositories/app_repository.dart' as _i808;
import '../../domain/repositories/audio_file_repository.dart' as _i670;
import '../../domain/repositories/recording_repository.dart' as _i326;
import '../../domain/repositories/theme_repository.dart' as _i964;
import '../../domain/services/speech_service.dart' as _i985;
import '../../domain/usecases/audio/get_imported_audio_files.dart' as _i90;
import '../../domain/usecases/audio/pick_audio_file.dart' as _i811;
import '../../domain/usecases/audio/save_audio_file.dart' as _i292;
import '../../domain/usecases/audio/update_audio_file.dart' as _i1017;
import '../../domain/usecases/check_onboarding_status.dart' as _i298;
import '../../domain/usecases/complete_onboarding.dart' as _i346;
import '../../domain/usecases/recording/delete_recording.dart' as _i12;
import '../../domain/usecases/recording/get_recording_by_id.dart' as _i593;
import '../../domain/usecases/recording/get_recordings.dart' as _i222;
import '../../domain/usecases/recording/save_recording.dart' as _i120;
import '../../domain/usecases/recording/search_recordings.dart' as _i1047;
import '../../domain/usecases/recording/update_recording.dart' as _i327;
import '../../domain/usecases/speech/initialize_speech.dart' as _i905;
import '../../domain/usecases/speech/start_speech_recognition.dart' as _i822;
import '../../domain/usecases/speech/stop_speech_recognition.dart' as _i899;
import '../../domain/usecases/theme/get_theme_mode.dart' as _i202;
import '../../domain/usecases/theme/set_theme_mode.dart' as _i598;
import '../../presentation/bloc/audio_detail/audio_detail_bloc.dart' as _i872;
import '../../presentation/bloc/history/history_bloc.dart' as _i944;
import '../../presentation/bloc/import_audio/import_audio_bloc.dart' as _i42;
import '../../presentation/bloc/onboarding/onboarding_bloc.dart' as _i963;
import '../../presentation/bloc/permission/permission_bloc.dart' as _i595;
import '../../presentation/bloc/recording/recording_bloc.dart' as _i828;
import '../../presentation/bloc/splash/splash_bloc.dart' as _i976;
import '../../presentation/bloc/theme/theme_cubit.dart' as _i258;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i944.HistoryBloc>(() => _i944.HistoryBloc());
    gh.factory<_i595.PermissionBloc>(() => _i595.PermissionBloc());
    gh.lazySingleton<_i670.AudioFileRepository>(
        () => _i247.AudioFileRepositoryImpl());
    gh.lazySingleton<_i985.SpeechService>(() => _i459.SpeechServiceImpl());
    gh.lazySingleton<_i964.ThemeRepository>(
        () => _i858.ThemeRepositoryImpl(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i326.RecordingRepository>(
        () => _i524.RecordingRepositoryImpl());
    gh.lazySingleton<_i822.StartSpeechRecognition>(
        () => _i822.StartSpeechRecognition(gh<_i985.SpeechService>()));
    gh.lazySingleton<_i899.StopSpeechRecognition>(
        () => _i899.StopSpeechRecognition(gh<_i985.SpeechService>()));
    gh.lazySingleton<_i905.InitializeSpeech>(
        () => _i905.InitializeSpeech(gh<_i985.SpeechService>()));
    gh.lazySingleton<_i202.GetThemeMode>(
        () => _i202.GetThemeMode(gh<_i964.ThemeRepository>()));
    gh.lazySingleton<_i598.SetThemeMode>(
        () => _i598.SetThemeMode(gh<_i964.ThemeRepository>()));
    gh.lazySingleton<_i292.SaveAudioFile>(
        () => _i292.SaveAudioFile(gh<_i670.AudioFileRepository>()));
    gh.lazySingleton<_i1017.UpdateAudioFile>(
        () => _i1017.UpdateAudioFile(gh<_i670.AudioFileRepository>()));
    gh.lazySingleton<_i90.GetImportedAudioFiles>(
        () => _i90.GetImportedAudioFiles(gh<_i670.AudioFileRepository>()));
    gh.lazySingleton<_i811.PickAudioFile>(
        () => _i811.PickAudioFile(gh<_i670.AudioFileRepository>()));
    gh.factory<_i828.RecordingBloc>(() => _i828.RecordingBloc(
          gh<_i905.InitializeSpeech>(),
          gh<_i822.StartSpeechRecognition>(),
          gh<_i899.StopSpeechRecognition>(),
        ));
    gh.factory<_i872.AudioDetailBloc>(
        () => _i872.AudioDetailBloc(gh<_i1017.UpdateAudioFile>()));
    gh.lazySingleton<_i1041.LocalDataSource>(
        () => _i1041.LocalDataSourceImpl(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i12.DeleteRecording>(
        () => _i12.DeleteRecording(gh<_i326.RecordingRepository>()));
    gh.lazySingleton<_i593.GetRecordingById>(
        () => _i593.GetRecordingById(gh<_i326.RecordingRepository>()));
    gh.lazySingleton<_i327.UpdateRecording>(
        () => _i327.UpdateRecording(gh<_i326.RecordingRepository>()));
    gh.lazySingleton<_i222.GetRecordings>(
        () => _i222.GetRecordings(gh<_i326.RecordingRepository>()));
    gh.lazySingleton<_i1047.SearchRecordings>(
        () => _i1047.SearchRecordings(gh<_i326.RecordingRepository>()));
    gh.lazySingleton<_i120.SaveRecording>(
        () => _i120.SaveRecording(gh<_i326.RecordingRepository>()));
    gh.factory<_i258.ThemeCubit>(() => _i258.ThemeCubit(
          gh<_i202.GetThemeMode>(),
          gh<_i598.SetThemeMode>(),
        ));
    gh.factory<_i42.ImportAudioBloc>(() => _i42.ImportAudioBloc(
          gh<_i811.PickAudioFile>(),
          gh<_i292.SaveAudioFile>(),
        ));
    gh.lazySingleton<_i808.AppRepository>(
        () => _i45.AppRepositoryImpl(gh<_i1041.LocalDataSource>()));
    gh.lazySingleton<_i346.CompleteOnboarding>(
        () => _i346.CompleteOnboarding(gh<_i808.AppRepository>()));
    gh.lazySingleton<_i298.CheckOnboardingStatus>(
        () => _i298.CheckOnboardingStatus(gh<_i808.AppRepository>()));
    gh.factory<_i963.OnboardingBloc>(
        () => _i963.OnboardingBloc(gh<_i346.CompleteOnboarding>()));
    gh.factory<_i976.SplashBloc>(
        () => _i976.SplashBloc(gh<_i298.CheckOnboardingStatus>()));
    return this;
  }
}
