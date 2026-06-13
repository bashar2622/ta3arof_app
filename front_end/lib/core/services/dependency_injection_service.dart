import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/services/socket_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/api/api_interceptor.dart';
import 'package:ta3arof/core/utils/api/dio_consumer.dart';
import 'package:ta3arof/core/utils/global_context.dart';
import 'package:ta3arof/core/utils/storage/hive_token_storage.dart';
import 'package:ta3arof/core/utils/storage/refresh_token_repo.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/features/add_freind/data/data_source/remote/search_user_data_source.dart';
import 'package:ta3arof/features/add_freind/data/repository/search_user_repository_impl.dart';
import 'package:ta3arof/features/add_freind/domain/repository/search_user_repository.dart';
import 'package:ta3arof/features/add_freind/domain/usecase/search_user_usecase.dart';
import 'package:ta3arof/features/auth/login/data/data_sources/remote/login_data_source.dart';
import 'package:ta3arof/features/auth/login/data/repositories/login_repository_impl.dart';
import 'package:ta3arof/features/auth/login/domain/repositories/login_repository.dart';
import 'package:ta3arof/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:ta3arof/features/auth/login/presentation/bloc/login_cubit.dart';
import 'package:ta3arof/features/auth/register/data/data_sources/remote/register_data_source.dart';
import 'package:ta3arof/features/auth/register/data/repositories/register_repository_impl.dart';
import 'package:ta3arof/features/auth/register/domain/repositories/register_repository.dart';
import 'package:ta3arof/features/auth/register/domain/usecases/register_usecase.dart';
import 'package:ta3arof/features/auth/register/presentation/bloc/signup_cubit.dart';
import 'package:ta3arof/features/auth/reset_password/data/data_source/remote/reset_password_data_sources.dart';
import 'package:ta3arof/features/auth/reset_password/data/repository/reset_password_repository_impl.dart';
import 'package:ta3arof/features/auth/reset_password/domain/repository/reset_passeod_repository.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/reset_password_use_case.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/send_otp_use_case.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/verify_otp_use_case.dart';
import 'package:ta3arof/features/auth/reset_password/presentation/bloc/bloc/resetpassword_bloc.dart';
import 'package:ta3arof/features/chat/data/data_source/remote/chat_room_remote_data_source.dart';
import 'package:ta3arof/features/chat/data/data_source/remote/user_chats_remote_data_source.dart';
import 'package:ta3arof/features/chat/data/repository/chat_room_repository_impl.dart'
    show ChatRoomRepositoryImpl;
import 'package:ta3arof/features/chat/domain/repository/chat_room_repository.dart';
import 'package:ta3arof/features/chat/domain/repository/user_chats_repository.dart';
import 'package:ta3arof/features/chat/domain/use_case/get_my_chats_usecase.dart';
import 'package:ta3arof/features/chat/domain/use_case/get_my_messages_usecase.dart';
import 'package:ta3arof/features/chat/domain/use_case/send_message_usecase.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:ta3arof/features/chat/presentation/bloc/user_chats/bloc/userchats_bloc.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/data/data_sources/remote/flow_mandatory_data_sources.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/data/repositories/flow_mandatory_repository_impl.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_get_interests.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_location_step_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step1_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step2_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step3_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/home/data/datasources/locale/home_local_data_source.dart';
import 'package:ta3arof/features/home/data/datasources/remote/home_data_source.dart';
import 'package:ta3arof/features/home/data/repositories/home_repository_impl.dart';
import 'package:ta3arof/features/home/domain/repository/home_repository.dart';
import 'package:ta3arof/features/home/domain/usecases/home_usecase.dart';
import 'package:ta3arof/features/home/domain/usecases/nearby_usecase.dart';
import 'package:ta3arof/features/home/presentation/screen/bloc/home_bloc.dart';
import 'package:ta3arof/features/network/network_cubit.dart';
import 'package:ta3arof/features/notifiication/data/data_source/locale/notification_local_data_source.dart';
import 'package:ta3arof/features/notifiication/data/data_source/remote/notification_data_source.dart';
import 'package:ta3arof/features/notifiication/domain/repository/notification_repository.dart';
import 'package:ta3arof/features/notifiication/domain/use_case/fetch_notification_usecase.dart';
import 'package:ta3arof/features/notifiication/presentation/bloc/notification_bloc.dart';
import 'package:ta3arof/features/offers/data/data_source/offers_remote_data_source.dart';
import 'package:ta3arof/features/offers/data/repository/offers_repository_impl.dart';
import 'package:ta3arof/features/offers/domain/use_case/claim_offer_use_case.dart';
import 'package:ta3arof/features/offers/domain/use_case/get_offers_use_case.dart';
import 'package:ta3arof/features/offers/presentation/state_managment/offers_bloc.dart';
import 'package:ta3arof/features/profile/data/data_sources/remote/profile_remote_date_sources.dart';
import 'package:ta3arof/features/profile/data/repository/profile_repository_impl.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';
import 'package:ta3arof/features/profile/domain/usecase/interests_get_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/interests_update_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/profile_get_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/profile_update_usecase.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/features/setting/bloc/setting_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// ignore: depend_on_referenced_packages
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ta3arof/features/add_freind/presentation/bloc/usersearch_bloc.dart';
import 'package:ta3arof/features/store/data/data_source/remote/store_remote_data_source.dart';
import 'package:ta3arof/features/store/data/repository/store_repository_impl.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';
import 'package:ta3arof/features/store/domain/use_case/exchange_points.dart';
import 'package:ta3arof/features/store/domain/use_case/get_store_use_case.dart';
import 'package:ta3arof/features/store/domain/use_case/prize_exchange_use_case.dart';
import 'package:ta3arof/features/store/domain/use_case/purchase_coins_use_case.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';
import 'package:ta3arof/features/streak_system/data/data_source/streak_remote_data_scource.dart';
import 'package:ta3arof/features/streak_system/data/repository/streak_repository.dart';
import 'package:ta3arof/features/streak_system/domain/usecase/check_in_usecase.dart';
import 'package:ta3arof/features/streak_system/domain/usecase/get_streak_usecase.dart';
import 'package:ta3arof/features/streak_system/presentation/bloc/streak_bloc.dart';
import 'package:ta3arof/features/user_daily_task_notify/user_daily_task_notify_bloc.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ta3arof/features/notifiication/data/repository/notification_repository_impl.dart';
import 'package:ta3arof/features/chat/data/repository/user_chat_repository_impl.dart';

final sl = GetIt.instance;

Future<void> initDependency() async {
  // -----------------------------------------------------------------------
  // 1. الطبقة الأولى: الأساسيات (Storage & Constants)
  // -----------------------------------------------------------------------

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);

  sl.registerLazySingleton<SharedPreferenceStorage>(
    () => SharedPreferenceStorage(sharedPreferences: sl()),
  );

  await Hive.initFlutter();
  const secureStorage = FlutterSecureStorage();

  var encryptionKey = await secureStorage.read(
    key: AppConstantce.encryptionKey,
  );
  if (encryptionKey == null) {
    var key = Hive.generateSecureKey();
    await secureStorage.write(
      key: AppConstantce.encryptionKey,
      value: base64UrlEncode(key),
    );
    encryptionKey = base64UrlEncode(key);
  }
  final keyDecoded = base64Url.decode(encryptionKey);
  var secureBox = await Hive.openBox(
    AppConstantce.secureBoxkey,
    encryptionCipher: HiveAesCipher(keyDecoded),
  );

  sl.registerLazySingleton<HiveStorageService>(
    () => HiveStorageService(secureBox),
  );

  // -----------------------------------------------------------------------
  // 2. الطبقة الثانية: الـ Bloc الأساسي (لا يعتمد على Dio)
  // -----------------------------------------------------------------------
  sl.registerSingleton<AuthBloc>(AuthBloc(storage: sl()));

  // -----------------------------------------------------------------------
  // 3. الطبقة الثالثة: إعدادات Dio (الحل السحري لمنع الـ Loop)
  // -----------------------------------------------------------------------

  // أ. نسخة Dio "نظيفة" (Clean) بدون أي Interceptors - تستخدم للـ Refresh فقط
  sl.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: EndPoint.baseUrl)),
    instanceName: 'cleanDio',
  );

  // ب. الـ RefreshTokenRepo (نحقن فيه النسخة النظيفة)
  sl.registerLazySingleton<RefreshTokenRepo>(
    () => RefreshTokenRepo(
      api: DioConsumer(dio: sl<Dio>(instanceName: 'cleanDio')),
      tokenStorage: sl<HiveStorageService>(),
    ),
  );

  // ج. نسخة Dio "الأساسية" (Main) - التي ستستخدمها كل الـ DataSources
  sl.registerSingleton<Dio>(
    Dio(
      BaseOptions(
        baseUrl: EndPoint.baseUrl,
        headers: {'Accept-Language': 'ar'},
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    ),
  );

  // د. إضافة الـ Interceptor للنسخة الأساسية "فقط"
  sl<Dio>().interceptors.add(
    ApiInterceptor(
      storage: sl<HiveStorageService>(),
      refreshRepo: sl<RefreshTokenRepo>(),
      authBloc: sl<AuthBloc>(),
      dio: sl<Dio>(), // لإعادة تنفيذ الطلبات الفاشلة
      cleanDio: sl<Dio>(instanceName: 'cleanDio'),
    ),
  );

  sl.registerSingleton<GlobalContext>(GlobalContext());

  await Hive.openBox('sync_queue');
  await Hive.openBox('notification');

  sl.registerLazySingleton<SyncService>(() => SyncService());

  sl.registerLazySingleton<LaravelEchoService>(() => LaravelEchoService());

  // -----------------------------------------------------------------------
  // 4. الطبقة الرابعة: الـ Consumers والـ DataSources
  // -----------------------------------------------------------------------
  // الـ ApiConsumer العام يستخدم النسخة الأساسية (المحمية بالـ Interceptor)
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: sl<Dio>()));

  sl.registerLazySingleton<LoginDataSource>(() => LoginDioDataSourceImpl(sl()));
  sl.registerLazySingleton<FlowMandatoryDataSources>(
    () => FlowMandatoryDataSourcesImpl(sl()),
  );
  sl.registerLazySingleton<RegisterDataSource>(
    () => RegisterDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<StreakRemoteDataSource>(
    () => StreakRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<HomeDataSource>(() => HomeDataSourceImpl(sl()));
  sl.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDatSourceImpl(sl()),
  );

  sl.registerLazySingleton<ProfileRemoteDateSources>(
    () => ProfileRemoteDateSourcesImpl(sl()),
  );
  sl.registerLazySingleton<ResetPasswordDataSources>(
    () => ResetPasswordDataSourcesImpl(apiConsumer: sl()),
  );
  sl.registerLazySingleton<SearchUserDataSource>(
    () => SearchUserDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<NotificationLocalDataSource>(
    () => NotificationLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<UserChatsRemoteDataSource>(
    () => UserChatsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ChatRoomRemoteDataSource>(
    () => ChatRoomRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<StoreRemoteDataSource>(
    () => StoreRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<OffersRemoteDataSource>(
    () => OffersRemoteDataSourceImpl(sl()),
  );
  // -----------------------------------------------------------------------
  // 5. الطبقة الخامسة: الـ Repositories والـ UseCases
  // -----------------------------------------------------------------------
  sl.registerLazySingleton<FlowMandatoryRepository>(
    () => FlowMandatoryRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<SearchUserRepository>(
    () => SearchUserRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<RegisterRepository>(
    () => RegisterRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<StreakRepository>(() => StreakRepositoryImpl(sl()));
  sl.registerLazySingleton<ResetPasseodRepository>(
    () => ResetPasswordRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(sl()));
  sl.registerLazySingleton<LoginRepository>(() => LoginRepositoryImpl(sl()));
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<UserChatsRepository>(
    () => UserChatRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ChatRoomRepository>(
    () => ChatRoomRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<StoreRepository>(() => StoreRepositoryImpl(sl()));
  sl.registerLazySingleton<OffersRepository>(() => OffersRepositoryImpl(sl()));
  ///////////////usecase
  sl.registerLazySingleton<GetOffersUseCase>(() => GetOffersUseCase(sl()));
  sl.registerLazySingleton<GetMyChatsUsecase>(
    () => GetMyChatsUsecase(repo: sl()),
  );
  sl.registerLazySingleton<FetchNotificationUsecase>(
    () => FetchNotificationUsecase(repo: sl()),
  );
  sl.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(loginRepository: sl()),
  );
  sl.registerLazySingleton<RegisterUsecase>(
    () => RegisterUsecase(registerRepository: sl()),
  );

  sl.registerLazySingleton<GetAllUserUsecase>(
    () => GetAllUserUsecase(homeRepository: sl()),
  );
  sl.registerLazySingleton<NearbyUsecase>(
    () => NearbyUsecase(homeRepository: sl()),
  );
  sl.registerLazySingleton<FlowMandatorySubmitStep1Usecase>(
    () => FlowMandatorySubmitStep1Usecase(flowMandatoryRepository: sl()),
  );
  sl.registerLazySingleton<FlowMandatorySubmitStep2Usecase>(
    () => FlowMandatorySubmitStep2Usecase(flowMandatoryRepository: sl()),
  );
  sl.registerLazySingleton<FlowMandatorySubmitStep3Usecase>(
    () => FlowMandatorySubmitStep3Usecase(flowMandatoryRepository: sl()),
  );
  sl.registerLazySingleton<FlowMandatoryGetInterestsUsecase>(
    () => FlowMandatoryGetInterestsUsecase(flowMandatoryRepository: sl()),
  );
  sl.registerLazySingleton<FlowMandatoryLocationStepUsecase>(
    () => FlowMandatoryLocationStepUsecase(flowMandatoryRepository: sl()),
  );
  sl.registerLazySingleton<ProfileUpdateUsecase>(
    () => ProfileUpdateUsecase(profileRepository: sl()),
  );
  sl.registerLazySingleton<ProfileGetUsecase>(
    () => ProfileGetUsecase(profileRepository: sl()),
  );
  sl.registerLazySingleton<InterestsGetUsecase>(
    () => InterestsGetUsecase(profile: sl()),
  );
  sl.registerLazySingleton<InterestsUpdateUsecase>(
    () => InterestsUpdateUsecase(profileRepository: sl()),
  );
  sl.registerLazySingleton<SearchUserUsecase>(
    () => SearchUserUsecase(searchUserRepository: sl()),
  );
  sl.registerLazySingleton<SendOtpUseCase>(
    () => SendOtpUseCase(resetPasseodRepository: sl()),
  );
  sl.registerLazySingleton<VerifyOtpUseCase>(
    () => VerifyOtpUseCase(resetPasseodRepository: sl()),
  );
  sl.registerLazySingleton<ResetPasswordUseCase>(
    () => ResetPasswordUseCase(resetPasseodRepository: sl()),
  );
  sl.registerLazySingleton<GetMyMessagesUsecase>(
    () => GetMyMessagesUsecase(repo: sl()),
  );
  sl.registerLazySingleton<SendMessageUsecase>(
    () => SendMessageUsecase(repo: sl()),
  );
  sl.registerLazySingleton<GetStreakUseCase>(() => GetStreakUseCase(sl()));
  sl.registerLazySingleton<CheckInUseCase>(() => CheckInUseCase(sl()));

  sl.registerLazySingleton<PurchaseCoinsUseCase>(
    () => PurchaseCoinsUseCase(storeRepository: sl()),
  );
  sl.registerLazySingleton<ExchangePointsUsecase>(
    () => ExchangePointsUsecase(storeRepository: sl()),
  );
  sl.registerLazySingleton<GetStoreUseCase>(
    () => GetStoreUseCase(storeRepository: sl()),
  );
  sl.registerLazySingleton<PrizeExchangeUseCase>(
    () => PrizeExchangeUseCase(storeRepository: sl()),
  );

  sl.registerLazySingleton<ClaimOfferUseCase>(() => ClaimOfferUseCase(sl()));

  // -----------------------------------------------------------------------
  // 6. الطبقة السادسة: الـ Blocs والـ Cubits
  // -----------------------------------------------------------------------
  sl.registerSingleton<Connectivity>(Connectivity());
  sl.registerSingleton<NetworkCubit>(NetworkCubit());
  sl.registerSingleton<SettingBloc>(SettingBloc());

  sl.registerFactory<HomeBloc>(() => HomeBloc(sl(), sl()));
  sl.registerFactory<FlowmandatoryonboardingBloc>(
    () => FlowmandatoryonboardingBloc(
      authBloc: sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
    ),
  );

  sl.registerFactory<NotificationBloc>(
    () => NotificationBloc(fetchNotificationUsecase: sl()),
  );
  sl.registerFactory<UserchatsBloc>(() => UserchatsBloc(usecase: sl()));
  sl.registerFactory<LoginCubit>(
    () => LoginCubit(authBloc: sl(), loginUsecase: sl()),
  );
  sl.registerFactory<UserSearchBloc>(
    () => UserSearchBloc(searchUserUsecase: sl()),
  );
  sl.registerFactory<SignupCubit>(
    () => SignupCubit(authBloc: sl(), registerUsecase: sl()),
  );
  sl.registerFactory<ChatBloc>(
    () => ChatBloc(
      getMyMessagesUsecase: sl(),
      echoService: LaravelEchoService(),
      sendMessageUsecase: sl(),
    ),
  );
  sl.registerFactory<ResetpasswordBloc>(
    () => ResetpasswordBloc(
      sendOtpUseCase: sl(),
      verifyOtpUseCase: sl(),
      resetPasswordUseCase: sl(),
    ),
  );
  sl.registerFactory<ProfileBloc>(() => ProfileBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory<UserstateBloc>(() => UserstateBloc(sl(), sl()));
  sl.registerFactory<OffersBloc>(
    () => OffersBloc(offerUseCase: sl(), claimOfferUseCase: sl()),
  );

  sl.registerFactory<UserDailyTaskNotifyBloc>(
    () => UserDailyTaskNotifyBloc(sharedPreferences: sl()),
  );

  // داخل ملف الـ DI الخاص بك
  sl.registerLazySingleton(
    () => StoreBloc(
      prizeExchangeUseCase: sl(),
      getStoreUseCase: sl(),
      purchaseCoinsUseCase: sl(),
      exchangePointsUsecase: sl(),
    ),
  );

  sl.registerFactory<StreakBloc>(
    () => StreakBloc(
      checkInUseCase: sl(),
      getStreakUseCase: sl(),
      prefs: sl(),
      api: sl(),
    ),
  );

  /////////
  timeago.setLocaleMessages('ar', timeago.ArMessages());
}
