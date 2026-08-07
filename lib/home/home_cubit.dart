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
          'apiKey': 'cdbacf45a7474bdb9e0b2f557a96930e',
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

  ///===========search method=========================

  Future<void> getSearchData({required String query}) async {
    try {
      emit(HomeLoading());

      ///get request=================================
      final Response response = await dio.get(
        'https://newsapi.org/v2/everything',
        queryParameters: {
          "q": query,
          "apiKey": "cdbacf45a7474bdb9e0b2f557a96930e",
        },
      );

      ///prepossing =================================
      final articles = response.data['articles'] as List;

      ///=======loop on data=================
      final eachItemData = articles
          .map((e) => ArticleModel.fromJson(e))
          .toList();

      ///===================================================

      emit(HomeSuccess(eachItemData));

      ///=======handle error =========================================
    } on DioException catch (e) {
      emit(HomeFailure(e.message ?? "unknown exception"));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}
