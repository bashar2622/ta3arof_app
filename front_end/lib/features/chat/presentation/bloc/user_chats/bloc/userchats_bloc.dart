import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/features/chat/data/model/user_chat_model.dart';
import 'package:ta3arof/features/chat/domain/use_case/get_my_messages_usecase.dart';

part 'userchats_event.dart';
part 'userchats_state.dart';

class UserchatsBloc extends Bloc<UserchatsEvent, UserchatsState> {
  final GetMyChatsUsecase usecase;
  UserchatsBloc({required this.usecase}) : super(UserchatsInitial()) {
    on<FetchMyChatsEvent>((event, emit) async {
      emit(MychatsLoading());
      final result = await usecase.getMyChats();
      result.fold(
        (l) {
          emit(MychatsError(l.message));
        },
        (r) {
          emit(MychatsLoaded(r.data!));
        },
      );
    });
  }
}
