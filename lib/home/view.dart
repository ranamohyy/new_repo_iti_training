import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_projects/home/home_cubit.dart';
import 'package:iti_projects/home/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    ///===== 1- provide HomeCubit on scaffold  with BlocProvider==========================
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: Scaffold(
        ///==========2 -Bloc Builder on body =======================
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            ///3- Handle states ===================
            /// handle loading state
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            /// handle error
            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            /// handle success
            if (state is HomeSuccess) {
              return Column(
                crossAxisAlignment:  CrossAxisAlignment.stretch,
                children: [
                  Image.network(
                    state.model[0].image ??
                        'https://cdn.pixabay.com/photo/2017/06/26/19/03/news-2444778_1280.jpg',
                  ),

                  Expanded(
                    child: ListView.separated(
                      itemCount: state.model.length - 1,
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Expanded(
                              child: Image.network(
                                state.model[index + 1].image ??
                                    'https://cdn.pixabay.com/photo/2017/06/26/19/03/news-2444778_1280.jpg',
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment:  CrossAxisAlignment.stretch,

                                children: [
                                  Text(
                                    state.model[index + 1].author ??
                                        ' No Author',
                                  ),

                                  ///author
                                  Text(
                                    state.model[index + 1].disc ??
                                        ' No discription',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  ///description
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
