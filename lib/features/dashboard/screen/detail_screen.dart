import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/base/base_state.dart';
import 'package:news_app/core/base/base_stateful_widget.dart';
import 'package:news_app/core/theme/text_style.dart';
import 'package:news_app/core/widgets/app_bar_widget.dart';
import 'package:news_app/core/widgets/text_view_widget.dart';
import 'package:news_app/features/dashboard/bloc/dashboard_bloc.dart';

class DetailScreen extends BaseStatefulWidget {
  final int index;
  const DetailScreen({super.key, required this.index});

  @override
  BaseStatefulWidgetState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends BaseStatefulWidgetState<DetailScreen> {
  @override
  Widget buildBody(BuildContext context) {
    final dasboardCubit = context.read<DashboardBloc>();
    return Scaffold(
      appBar: AppBarWidget(appTitle: 'Detail Screen'),
      body: BlocBuilder<DashboardBloc, BaseState>(
        builder: (context, state) {
          return Center(
            child: (state is Loading)
                ? CircularProgressIndicator()
                : Column(
                    children: [
                      CachedNetworkImage(
                        imageUrl:
                            dasboardCubit
                                .newsModel[widget.index]
                                ?.newsImageUrl ??
                            '',
                        placeholder: (context, url) =>
                            CircularProgressIndicator(),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                      5.verticalSpace,
                      TextViewWidget(
                        text:
                            dasboardCubit.newsModel[widget.index]?.title ?? '',
                        textStyle: AppTextStyle.bold18.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      3.verticalSpace,
                      TextViewWidget(
                        text:
                            dasboardCubit
                                .newsModel[widget.index]
                                ?.description ??
                            '',
                        textStyle: AppTextStyle.regular14.copyWith(
                          color: Colors.black,
                        ),
                        mLine: 10,
                      ),
                      10.verticalSpace,
                    ],
                  ),
          );
        },
      ),
    );
  }
}
