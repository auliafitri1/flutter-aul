class Product {
  final String name;
  final String price;
  final String quantity;
  final String image;
  final String description;

  Product(
    this.name,
    this.price,
    this.quantity,
    this.image,
    this.description,
  );
}

// Data produk sesuai assets
final List<Product> allData = [
  Product(
    'Blouse Casual',
    '120.000',
    'Ukuran: S, M, L',
    'assets/blouse.png',
    'Blouse casual berbahan katun premium, adem dipakai, cocok untuk kegiatan sehari-hari maupun acara santai. Desain simple namun tetap stylish.',
  ),
  Product(
    'Celana Kulot',
    '150.000',
    'Ukuran: M, L, XL',
    'assets/celana kulot.png',
    'Celana kulot berbahan katun linen, nyaman dipakai dan cocok dipadukan dengan atasan casual maupun formal.',
  ),
  Product(
    'Dress Floral',
    '185.000',
    'Ukuran: S, M, L, XL',
    'assets/dress floral.png',
    'Dress motif bunga dengan potongan A-line yang feminim, cocok untuk acara formal maupun semi-formal. Bahan ringan dan nyaman di kulit.',
  ),
  Product(
    'Sweater Crop',
    '140.000',
    'Ukuran: S, M',
    'assets/sweater crop.png',
    'Sweater crop trendy berbahan fleece halus, hangat, dan modis. Cocok untuk gaya streetwear atau tampilan santai.',
  ),
  Product(
    'Tanktop Casual',
    '100.000',
    'Ukuran: S, M, L',
    'assets/tanktop.png',
    'Tanktop casual berbahan katun ringan, cocok untuk cuaca panas dan aktivitas santai.',
  ),
  Product(
    'Cardigan Rajut',
    '175.000',
    'Ukuran: All Size',
    'assets/cardigan.png',
    'Cardigan rajut premium dengan tekstur halus dan hangat, cocok digunakan saat cuaca dingin atau untuk layering fashion.',
  ),
];


final List<Product> allDataList = [
  Product(
    'Blouse Casual',
    '120.000',
    'Ukuran: S, M, L',
    'assets/blouse.png',
    'Blouse casual berbahan katun premium, adem dipakai, cocok untuk kegiatan sehari-hari maupun acara santai.',
  ),
  Product(
    'Celana Kulot',
    '150.000',
    'Ukuran: M, L, XL',
    'assets/celana_kulot.png',
    'Celana kulot berbahan katun linen, nyaman dipakai dan cocok dipadukan dengan atasan casual maupun formal.',
  ),
  Product(
    'Dress Floral',
    '185.000',
    'Ukuran: S, M, L, XL',
    'assets/dress_floral.png',
    'Dress motif bunga dengan potongan A-line yang feminim, cocok untuk acara formal maupun semi-formal.',
  ),
  Product(
    'Sweater Crop',
    '140.000',
    'Ukuran: S, M',
    'assets/sweater_crop.png',
    'Sweater crop trendy berbahan fleece halus, hangat, dan modis. Cocok untuk gaya streetwear atau tampilan santai.',
  ),
  Product(
    'Tanktop Casual',
    '100.000',
    'Ukuran: S, M, L',
    'assets/tanktop.png',
    'Tanktop casual berbahan katun ringan, cocok untuk cuaca panas dan aktivitas santai.',
  ),
  Product(
    'Cardigan Rajut',
    '175.000',
    'Ukuran: All Size',
    'assets/cardigan.png',
    'Cardigan rajut premium dengan tekstur halus dan hangat, cocok digunakan saat cuaca dingin atau untuk layering fashion.',
  ),
];

// Versi 2: Data dikelompokkan berdasarkan kategori
final Map<String, List<Product>> allDataMap = {
  "Baju": [
    Product(
      'Blouse Vintage',
      '155.000',
      'Ukuran: S, M, L',
      'assets/blouse_vintage.png',
      'Blouse motif vintage berbahan katun halus dengan detail pita di bagian depan, cocok untuk acara santai maupun semi-formal.',
    ),
    Product(
      'Kemeja Denim',
      '170.000',
      'Ukuran: M, L, XL',
      'assets/kemeja_denim.png',
      'Kemeja berbahan denim ringan dengan potongan loose fit, cocok untuk gaya casual harian.',
    ),
    Product(
      'Hoodie Crop',
      '190.000',
      'Ukuran: S, M, L',
      'assets/hoodie_crop.png',
      'Hoodie crop trendy dengan bahan fleece lembut, cocok untuk tampilan santai atau streetwear.',
    ),
  ],

  "Rok": [
    Product(
      'Rok Denim A-Line',
      '160.000',
      'Ukuran: S, M, L',
      'assets/rok_denim.png',
      'Rok denim potongan A-line dengan kancing depan, gaya santai dan stylish.',
    ),
    Product(
      'Rok Maxi Pleated',
      '180.000',
      'Ukuran: S, M, L, XL',
      'assets/rok_maxi.png',
      'Rok maxi model plisket panjang berbahan satin lembut, cocok untuk tampilan feminim.',
    ),
  ],

  "Dress": [
    Product(
      'Dress Satin Elegan',
      '250.000',
      'Ukuran: S, M, L',
      'assets/dress_satin.png',
      'Dress panjang berbahan satin mewah, cocok untuk acara malam atau pesta.',
    ),
    Product(
      'Mini Dress Polkadot',
      '195.000',
      'Ukuran: S, M',
      'assets/dress_polkadot.png',
      'Mini dress motif polkadot yang manis, cocok untuk gaya casual maupun semi-formal.',
    ),
  ]
};