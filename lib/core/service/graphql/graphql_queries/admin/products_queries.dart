import 'package:dansho_store/features/admin/add_products/data/models/create_product_request_body.dart';

class ProductsQueries {
  const ProductsQueries._();

  factory ProductsQueries() => _instance;

  static const ProductsQueries _instance = ProductsQueries._();

  Map<String, dynamic> getAllProductsMapQuery() {
    return {
      'query': '''
       {
         products {
           id
           title
           price
           images
           description

           category {
             id
             name
           }
          }
        }
      ''',
    };
  }

  Map<String, dynamic> createProductMapQuery({
    required CreateProductRequestBody body,
  }) {
    return {
      'query': r'''
       mutation CreateProduct(
       $title: String!, 
       $price: Float!,
       $description: String! ,
       $categoryId:Float! ,
       $imageList: [String!]!,
       ) {
         addProduct(
         data: {
         title: $title, 
         price: $price, 
         description: $description,
         categoryId: $categoryId,
         images: $imageList
         }
         ) {
           title
          }
        }
      ''',
      'variables': {
        'title': body.title,
        'price': body.price,
        'description': body.description,
        'categoryId': body.categoryId,
        'images': body.imageList,
      },
    };
  }

  // Map<String, dynamic> deleteProductMapQuery({required String categoryId}) {
  //   return {
  //     'query': r'''
  //      mutation Delete($categoryId: ID!) {
  //        deleteCategory(id: $categoryId)
  //       }
  //     ''',
  //     'variables': {'categoryId': categoryId},
  //   };
  // }

  // Map<String, dynamic> updateProductMapQuery({
  //   required UpdateCategoryRequestBody body,
  // }) {
  //   return {
  //     'query': r'''
  //      mutation Update($id: ID!, $name: String!, $image: String!) {
  //        updateCategory(id: $id, changes: {name: $name, image: $image}) {
  //          id
  //         }
  //       }
  //     ''',
  //     'variables': {'id': body.id, 'name': body.name, 'image': body.image},
  //   };
  // }
}
