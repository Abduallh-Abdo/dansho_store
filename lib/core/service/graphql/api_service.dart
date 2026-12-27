import 'package:dansho_store/core/app/upload_image/models/upload_image_response.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/create_category_response.dart';
import 'package:dansho_store/features/admin/add_categories/data/models/get_all_categories_response.dart';
import 'package:dansho_store/features/admin/add_products/data/models/create_product_request_body.dart';
import 'package:dansho_store/features/admin/add_products/data/models/get_all_product_reponse.dart';
import 'package:dansho_store/features/admin/dashboard/data/models/categories_number_responase.dart';
import 'package:dansho_store/features/admin/dashboard/data/models/products_number_responase.dart';
import 'package:dansho_store/features/admin/dashboard/data/models/users_number_responase.dart';
import 'package:dansho_store/features/auth/data/models/login_response.dart';
import 'package:dansho_store/features/auth/data/models/signup_response.dart';
import 'package:dansho_store/features/auth/data/models/user_role_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

const String baseUrl = 'https://api.escuelajs.co';
const String graphql = '/graphql';

@RestApi(baseUrl: baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(graphql)
  Future<LoginResponse> login(@Body() Map<String, dynamic> mutation);

  @GET('/api/v1/auth/profile')
  Future<UserRoleResponse> userRole();

  @POST('/api/v1/files/upload')
  Future<UploadImageResponse> uploadImage(@Body() FormData file);

  @POST(graphql)
  Future<SignupRepsonse> signup(@Body() Map<String, dynamic> mutation);
  @POST(graphql)
  Future<UsersNumberResponse> numberOfUsers(@Body() Map<String, dynamic> query);
  @POST(graphql)
  Future<ProductsNumberResponse> numberOfProducts(
    @Body() Map<String, dynamic> query,
  );
  @POST(graphql)
  Future<CategoriesNumberResponse> numberOfCategories(
    @Body() Map<String, dynamic> query,
  );
  @POST(graphql)
  Future<GetAllCategoriesResponse> getAllCategories(
    @Body() Map<String, dynamic> query,
  );

  @POST(graphql)
  Future<CreateCategoryResponse> createCategory(
    @Body() Map<String, dynamic> mutation,
  );

  @POST(graphql)
  Future<void> deleteCategory(@Body() Map<String, dynamic> mutation);
  
  @POST(graphql)
  Future<void> updateCategory(@Body() Map<String, dynamic> mutation);
  
  @POST(graphql)
  Future<GetAllProductReponse> getAllProducts(
    @Body() Map<String, dynamic> query,
  );
   
  @POST(graphql)
  Future<void> createProduct(
    @Body() Map<String, dynamic> mutation,
  );
   
}
