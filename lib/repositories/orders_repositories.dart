import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/order_details.dart';

class OrderRepositories {
  Future<List<OrderdetailsModel>> getuserorders() async {
    List<OrderdetailsModel> orderDetails = [];
    QuerySnapshot orderdocuments = await firebaseFirestore
        .collection('orders')
        .where('userId', isEqualTo: firebaseAuth.currentUser!.uid)
        .get();
    for (var element in orderdocuments.docs) {
      orderDetails.addAll(await _getorderdeyails(element.id));
    }
    return orderDetails;
  }

  Future<List<OrderdetailsModel>> _getorderdeyails(String orderId) async {
    return await firebaseFirestore
        .collection('orders')
        .doc(orderId)
        .collection('order details')
        .get()
        .then((value) => value.docs
            .map(
              (e) => OrderdetailsModel.fromSnap(e),
            )
            .toList());
  }

  Future<void> deleorder(
    OrderdetailsModel orderDetail,
  ) async {
    DocumentReference orderDetailDoc =
        firebaseFirestore.collection('orders').doc(orderDetail.orderId);
    await orderDetailDoc.collection('order details').get().then(
      (value) async {
        if (value.docs.length > 1) {
          await orderDetailDoc
              .collection('order details')
              .doc(orderDetail.orderDocId)
              .delete();
          DocumentSnapshot documentSnapshot = await orderDetailDoc.get();
          num total = await documentSnapshot.get('totalprice') as num;
          num newtotal =
              total - (orderDetail.orerQuantite * orderDetail.prodocuctprice);
          await orderDetailDoc.update({'totalprice': newtotal});
        } else if (value.docs.length == 1) {
          await orderDetailDoc.delete();
        }
      },
    );
  }
}
