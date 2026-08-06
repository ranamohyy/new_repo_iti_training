import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_projects/models/article_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInital());

  ///====================1 - object from dio =======================
  final dio = Dio();

  ///==============================================================
  Future<void> getHomeData() async {
    try {
      /// loading state
      emit(HomeLoading());

      /// get url
      final Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines',
        queryParameters: {
          'country': 'us',
          'apiKey': '6a2bfa8471a048ddab606150547fe945',
        },
      );

      /// get articles only
      final article = response.data['articles'] as List;

      /// loop on data to pass to named constructor
      final data = article.map((art) => ArticleModel.fromJson(art)).toList();

      /// success state
      emit(HomeSuccess(data));

      ///=======handle errors ===============
    } on DioException catch (e) {
      emit(HomeFailure(e.message ?? ' unknown error'));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}
