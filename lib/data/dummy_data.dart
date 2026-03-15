import '../models/product.dart';

final List<Map<String, dynamic>> productJsonData = [
  {
    "id": "1",
    "name": "AirPods Pro (2nd Gen)",
    "description": "Aktif Gürültü Engelleme ve Şeffaf Mod ile muhteşem ses deneyimi.",
    "price": 249.0,
    "imageUrl": "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/MQD83?wid=1144&hei=1144&fmt=jpeg&qlt=90&.v=1660803972361"
  },
  {
    "id": "2",
    "name": "AirPods Max",
    "description": "Yüksek kaliteli ses ve endüstri lideri Aktif Gürültü Engelleme özellikli kulak üstü kulaklık.",
    "price": 549.0,
    "imageUrl": "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/airpods-max-select-silver-202011?wid=470&hei=556&fmt=png-alpha&.v=1604021221000"
  },
  {
    "id": "3",
    "name": "HomePod Mini",
    "description": "Odanızı dolduran 360 derece ses deneyimi sunan akıllı hoparlör.",
    "price": 99.0,
    "imageUrl": "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/homepod-mini-select-orange-202110?wid=940&hei=1112&fmt=png-alpha&.v=1632925511000"
  },
  {
    "id": "4",
    "name": "MacBook Pro 14\"",
    "description": "M3 Pro çipli, profesyoneller için tasarlanmış inanılmaz güçlü dizüstü bilgisayar.",
    "price": 1999.0,
    "imageUrl": "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/mbp14-spacegray-select-202310?wid=904&hei=840&fmt=jpeg&qlt=90&.v=1697230830200"
  }
];

List<Product> getDummyProducts() {
  return productJsonData.map((json) => Product.fromJson(json)).toList();
}