import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_projects/core/helpers/app_styles.dart';
import 'package:iti_projects/home/home_cubit.dart';
import 'package:iti_projects/home/home_state.dart';
import '../core/helpers/custom_app_bar.dart';
import '../news_details/news_details-screen.dart';
import '../widgets/category_item.dart';

///=========== 1- api data ===================
///========== 2- model data ==========================
///======== 3-cubit - state =========================
///=======  4- initial / loading / success / failure===========
///======== 5- add flutter_bloc , dio===================
///======= 5-cubit ==> object dio // function =loading / get dio / loop /success/ handle errors=========
///======= 6- view => provide BlocProvider Scafold // BlocBuilder=> body  // handles states ==================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = ['All', 'Sport', 'Education', 'Politic'];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    ///===== 1- provide HomeCubit on scaffold  with BlocProvider==========================
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar: CustomAppBar(),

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
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SeeMoreText(text: 'Breaking News'),
                    SizedBox(height: 12),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 8),
                        itemCount: 4,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          bool isSelected = selectedIndex == index;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                              if (categories[index] == 'All') {
                                context.read<HomeCubit>().getHomeData();
                              } else {
                                context.read<HomeCubit>().getSearchData(
                                  query: categories[index],
                                );
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 25),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: isSelected ? Colors.amber : Colors.white,
                                border: Border.all(color: Colors.black),
                              ),
                              child: Center(
                                child: Text(
                                  categories[index],
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 12),
                    SeeMoreText(text: 'News For You'),

                    SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        itemCount: state.model.length,
                        separatorBuilder: (context, index) => Divider(),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => NewsDetailsScreen(
                                    model: state.model[index],
                                  ),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    state.model[index].image ??
                                        'https://cdn.pixabay.com/photo/2017/06/26/19/03/news-2444778_1280.jpg',
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(
                                              Icons.error,
                                              color: Colors.red,
                                            ),
                                  ),
                                ),

                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,

                                    children: [
                                      Text(
                                        state.model[index].author ??
                                            ' No Author',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),

                                      ///author
                                      Text(
                                        state.model[index].disc ??
                                            ' No discription',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),

                                      ///description
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}

class SeeMoreText extends StatelessWidget {
  const SeeMoreText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: AppStyles.kText16Bold),
        Text('Sea More', style: AppStyles.kText12BlueBold),
      ],
    );
  }
}
