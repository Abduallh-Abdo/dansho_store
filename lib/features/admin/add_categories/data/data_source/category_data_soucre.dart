import 'package:dansho_store/core/service/graphql/api_service.dart';
import 'package:dansho_store/core/service/graphql/graphql_queries/admin/category_queries.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/create_category_request_body.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/create_category_response.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/get_all_categories_response.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/update_category_request_body.dart';

class CategoryDataSoucre {
  const new({required this._apiService});
  final ApiService _apiService;

  //? Get All Categories
  Future<GetAllCategoriesResponse> getAllCategories() async {
    final response = await _apiService.getAllCategories(
      CategoryQueries().getAllCategoriesMapQuery(),
    );
    return response;
  }

  //? Create Categories
  Future<CreateCategoryResponse> createCategory({
    required CreateCategoryRequestBody body,
  }) async {
    final response = await _apiService.createCategory(
      CategoryQueries().createCategoryMapQuery(body: body),
    );
    return response;
  }

  //? Delete Categories
  Future<void> deleteCategory({required String categoryId}) async {
    final response = await _apiService.deleteCategory(
      CategoryQueries().deleteCategoryMapQuery(categoryId: categoryId),
    );
    return response;
  }

  //? Update Categories
  Future<void> updateCategory({required UpdateCategoryRequestBody body}) async {
    final response = await _apiService.updateCategory(
      CategoryQueries().updateCategoryMapQuery(body: body),
    );
    return response;
  }
}
