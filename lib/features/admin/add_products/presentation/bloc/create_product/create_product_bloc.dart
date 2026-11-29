import 'dart:async';

import 'package:dansho_store/core/service/graphql/api_result.dart';
import 'package:dansho_store/features/admin/add_products/data/models/create_product_request_body.dart';
import 'package:dansho_store/features/admin/add_products/data/repo/product_admin_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_event.dart';
part 'create_product_state.dart';
part 'create_product_bloc.freezed.dart';

class CreateProductBloc extends Bloc<CreateProductEvent, CreateProductState> {
  CreateProductBloc({required this.productAdminRepo})
    : super(const _Initial()) {
    on<CreateNewProductEvent>(createProduct);
  }
  final ProductAdminRepo productAdminRepo;
  FutureOr<void> createProduct(
    CreateNewProductEvent event,
    Emitter<CreateProductState> emit,
  ) async {
    emit(const CreateProductState.loading());
    final result = await productAdminRepo.createAdminProduct(body: event.body);
    result.when(
      success: (data) {
        emit(const CreateProductState.success());
      },
      failure: (errorHandler) {
        emit(CreateProductState.error(error: errorHandler));
      },
    );
  }
}
