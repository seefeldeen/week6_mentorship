import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/movie_repo.dart';
import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository repository;
  int _currentPage = 1;
  bool _isLoadingMore = false;

  MovieBloc(this.repository) : super(MovieInitial()) {
    on<LoadMovies>(_onLoadMovies);
  }

  Future<void> _onLoadMovies(LoadMovies event, Emitter<MovieState> emit) async {
    if (_isLoadingMore) return; // منع التحميل المتكرر
    _isLoadingMore = true;

    try {
      final newMovies = await repository.fetchMovies(page: _currentPage);

      if (state is MovieLoaded) {
        // لو فيه بيانات قديمة، نضيف الجديد فوقها
        final currentState = state as MovieLoaded;
        final updatedMovies = [...currentState.movies, ...newMovies];

        emit(MovieLoaded(updatedMovies, _currentPage));
      } else {
        // أول تحميل للبيانات
        emit(MovieLoaded(newMovies, _currentPage));
      }

      _currentPage++; // نحدث الصفحة بعد التحميل الناجح
    } catch (e) {
      emit(MovieError(e.toString()));
    } finally {
      _isLoadingMore = false;
    }
  }
}
