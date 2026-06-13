import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/add_freind/domain/usecase/search_user_usecase.dart';

part 'usersearch_event.dart';
part 'usersearch_state.dart';

class UserSearchBloc extends Bloc<UserSearchEvent, UserSearchState> {
  final SearchUserUsecase searchUserUsecase;
  UserSearchBloc({required this.searchUserUsecase})
    : super(UserSearchInitial()) {
    on<ExecuteSearch>((event, emit) async {
      emit(UserSearchLoading());

      final user = await searchUserUsecase(event.query);
      user.fold(
        (l) {
          return emit(UserNotFound(l.message));
        },
        (r) {
          return emit(UserFound(r.data!));
        },
      );
    });
  }
}
