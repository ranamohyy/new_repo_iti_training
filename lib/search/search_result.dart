import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_projects/home/home_cubit.dart';
import 'package:iti_projects/home/home_state.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key, required this.query});
  final String query;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getSearchData(query: query),
      child: Scaffold(
        appBar: AppBar(title: Text('Search for $query')),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            /// handle states
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            /// fail
            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            /// success
            if (state is HomeSuccess) {
              return ListView.separated(
                itemCount: state.model.length,
                separatorBuilder: (context, index) => Divider(),
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(state.model[index].title ?? 'no book'),
                            Text(state.model[index].author ?? 'No author '),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Image.network(
                          state.model[index].image ??
                              'https://storage.ghost.io/c/a5/00/a5004977-0dd2-4bcd-9292-dd0e05d4c59e/content/images/size/w1200/2025/06/download--2-.png',
                          errorBuilder:
                              (
                                BuildContext context,
                                Object exception,
                                StackTrace? stackTrace,
                              ) {
                                return const Center(
                                  child: Icon(
                                    Icons.error,
                                    color: Colors.red,
                                    size: 40,
                                  ),
                                );
                              },
                        ),
                      ),
                    ],
                  );
                },
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
