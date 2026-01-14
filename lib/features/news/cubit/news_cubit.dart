import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_manager_app/features/news/cubit/news_state.dart';
import 'package:news_manager_app/features/news/data/news_repository.dart';

import '../../../core/errors/error_handler.dart';

class NewsCubit extends Cubit<NewsState> {
  final NewsRepository repository;

  NewsCubit(this.repository) : super(NewsInitial());

  Future<void> fetchNews() async {
    emit(NewsLoading());
    try {
      final news = await repository.fetchNews();
      emit(NewsLoaded(news));
    } catch (error) {
      final message = ErrorHandler.handle(error);
      emit(NewsError(message));
    }
  }
}
