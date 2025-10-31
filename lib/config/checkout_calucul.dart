import '../models/food_model.dart';

class CheckOutCalculate {

  double  subtotal (List<FoodModel> foods)=>_getSubTotal(foods);



  double _getSubTotal(List<FoodModel> foods) {
    return foods.fold(
        0.0,
        (subtotal, currentfood) =>
            subtotal + currentfood.productprice * currentfood.foodAuantite);
  }

  double gettotalprice(double amount, double deliverPrice, double tax) {
    return deliverPrice + tax + amount;
  }
  // late i will add fonctionality of chose delivery type and price
   double deliveryPrice(){
    return 15.0;
   }
    // olse tax will be updated by fonctionalty specifique
   double taxprice(){
    return 5.00;
   }








}
