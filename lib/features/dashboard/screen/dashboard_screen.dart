import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/base/base_state.dart';
import 'package:news_app/core/base/base_stateful_widget.dart';
import 'package:news_app/core/theme/text_style.dart';
import 'package:news_app/core/utils/app_enums.dart';
import 'package:news_app/core/widgets/app_bar_widget.dart';
import 'package:news_app/core/widgets/text_view_widget.dart';
import 'package:news_app/features/dashboard/bloc/dashboard_bloc.dart';

class DashboardScreen extends BaseStatefulWidget {
  const DashboardScreen({super.key});

  @override
  BaseStatefulWidgetState<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState extends BaseStatefulWidgetState<DashboardScreen> {
  final _dashboardCubit = DashboardBloc();

  @override
  void initState() {
    super.initState();

    _dashboardCubit.getTodaysNews();
  }

  @override
  Widget buildBody(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(appTitle: 'Top News'),
      body: BlocBuilder(
        bloc: _dashboardCubit,
        builder: (context, state) {
          return (state is Loading)
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: _dashboardCubit.newsModel.length,
                  itemBuilder: (context, index) {
                    final newsListItem = _dashboardCubit.newsModel[index];
                    return Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey.shade200,
                      ),
                      margin: EdgeInsets.all(5.r),
                      padding: EdgeInsets.all(3.r),
                      child: InkWell(
                        onTap: () {
                          context.pushNamed(
                            AppRouteName.detail.name,
                            extra: index,
                          );
                        },
                        child: Column(
                          children: [
                            CachedNetworkImage(
                              imageUrl: newsListItem?.newsImageUrl ?? '',
                              placeholder: (context, url) =>
                                  CircularProgressIndicator(),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                            ),
                            5.verticalSpace,
                            TextViewWidget(
                              text: newsListItem?.title ?? '',
                              textStyle: AppTextStyle.bold18.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            3.verticalSpace,
                            TextViewWidget(
                              text: newsListItem?.description ?? '',
                              textStyle: AppTextStyle.regular14.copyWith(
                                color: Colors.black,
                              ),
                              mLine: 2,
                            ),
                            10.verticalSpace,
                          ],
                        ),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
