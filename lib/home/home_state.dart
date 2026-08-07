

import 'package:iti_projects/models/article_model.dart';

///=============abtract class================
abstract class HomeState {}

///==========initail========================
class HomeInital extends HomeState{}

///==========loading========================
class HomeLoading extends HomeState{}

///==========success========================
class HomeSuccess extends HomeState{
  final List<ArticleModel> model;
  HomeSuccess(this.model);

}

///==========failure========================
class HomeFailure extends HomeState{
  final String msg;
  HomeFailure(this.msg);
}
