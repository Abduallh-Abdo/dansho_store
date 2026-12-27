import 'package:dansho_store/core/app/upload_image/cubit/upload_image_cubit.dart';
import 'package:dansho_store/core/common/toast/show_toast.dart';
import 'package:dansho_store/core/extensions/context_ext.dart';
import 'package:dansho_store/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateProductImage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: context.read<UploadImageCubit>().imageList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return BlocConsumer<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            state.whenOrNull(
              success: () => ShowToast.showToastSuccess(
                message: S.of(context).image_uploaded,
              ),
              error: (errMessage) =>
                  ShowToast.showToastError(message: errMessage),
            );
          },
          builder: (context, state) {
            return state.maybeWhen(
              loadingList: (indexId) {
                if (indexId == index) {
                  return Container(
                    height: 90.h,
                    width: context.width,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  );
                } else {
                  return SelectetYourProductImage(index: index, onTap: () {});
                }
              },

              orElse: () {
                return SelectetYourProductImage(
                  index: index,
                  onTap: () async {
                    await context.read<UploadImageCubit>().uploadImageList(
                      indexId: index,
                    );
                  },
                );
              },
            );
          },
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 6.h),
    );
  }
}

class SelectetYourProductImage extends StatelessWidget {
  const new({required this.index, required this.onTap, super.key});
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return context.read<UploadImageCubit>().imageList[index].isNotEmpty
        ? InkWell(
            onTap: onTap,
            child: Container(
              height: 90.h,
              width: context.width,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.8),
                borderRadius: BorderRadius.circular(15.r),
                image: DecorationImage(
                  image: NetworkImage(
                    context.read<UploadImageCubit>().imageList[index],
                  ),
                ),
              ),
            ),
          )
        : InkWell(
            onTap: onTap,
            child: Container(
              height: 90.h,
              width: context.width,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.8),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Center(
                child: Icon(
                  Icons.add_a_photo_outlined,
                  size: 50.sp,
                  color: Colors.white,
                ),
              ),
            ),
          );
  }
}
