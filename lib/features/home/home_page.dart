import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:krp/config/theme/app_colors.dart';
import 'package:krp/core/constants/App_constant.dart';
import 'package:krp/core/utils/extensions.dart';

import 'home_cubit.dart';
import 'home_state.dart';

class HomePage extends StatefulWidget {
  final HomeCubit cubit;

  const HomePage({super.key, required this.cubit});

  @override
  State<HomePage> createState() => _HomeState();
}

class _HomeState extends State<HomePage> {
  HomeCubit get cubit => widget.cubit;

  @override
  void initState() {
    super.initState();
    cubit.navigator.context = context;
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator.adaptive(
        onRefresh: cubit.home,
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            state as HomeState;
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'Home',
                  style: context.textTheme.headlineLarge?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              body: Padding(
                padding: AppPadding.horizontal,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Quick Tools',
                          style: context.textTheme.displayMedium?.copyWith(
                            color: AppColors.headingText,
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                    AppSpacing.xs.verticalSpace,
                    SizedBox(
                      height: 118.h,
                      child: ListView.separated(
                        itemCount: 10,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: AppGradients.cardGradient,
                              borderRadius: BorderRadius.circular(AppRadius.r),
                            ),
                            padding: AppPadding.screen,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 60.h,
                                  width: 60.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: context.colorScheme.primary,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.add,
                                      color: AppColors.primary,
                                    ),
                                    onPressed: () {},
                                  ),
                                ),
                                AppSpacing.xxs.verticalSpace,

                                Text(
                                  'Add',
                                  style: context.textTheme.titleLarge,
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return const SizedBox(width: AppSpacing.md);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
