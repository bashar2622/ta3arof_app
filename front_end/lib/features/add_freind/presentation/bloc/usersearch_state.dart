part of 'usersearch_bloc.dart';

abstract class UserSearchState extends Equatable {
  const UserSearchState();

  @override
  List<Object> get props => [];
}

class UserSearchInitial extends UserSearchState {}

class UserSearchLoading
    extends UserSearchState {} // هنا يظهر ليزر المسح لمدة ثانيتين

class UserFound extends UserSearchState {
  final UserAllDetailsModel user;
  const UserFound(this.user);
}

class UserNotFound extends UserSearchState {
  final String message;
  const UserNotFound(this.message);
}

class SearchError extends UserSearchState {
  final String message;
  const SearchError(this.message);
}
