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

final List<Product> dresses = [
  Product(
    'Dress Merah Elegant',
    '250.000',
    'Ukuran: S, M, L, XL',
    'assets/d1.png',
    'Dress merah dengan desain anggun, cocok untuk acara formal maupun pesta.',
  ),
  Product(
    'Dress Cream Simple',
    '200.000',
    'Ukuran: S, M, L',
    'assets/d2.png',
    'Dress cream polos dengan potongan simpel, nyaman dipakai sehari-hari.',
  ),
  Product(
    'Dress Beige Panjang',
    '220.000',
    'Ukuran: M, L, XL',
    'assets/d3.png',
    'Dress panjang warna beige, elegan untuk tampilan formal maupun semi formal.',
  ),
  Product(
    'Dress Biru Cute',
    '180.000',
    'Ukuran: S, M, L',
    'assets/d4.png',
    'Dress biru muda dengan model cute dan manis, cocok untuk jalan santai.',
  ),
  Product(
    'Dress Putih Midi',
    '230.000',
    'Ukuran: M, L',
    'assets/d6.png',
    'Dress putih midi yang minimalis, cocok untuk berbagai acara.',
  ),
  Product(
    'Dress Pink Sweet',
    '210.000',
    'Ukuran: S, M, L',
    'assets/d7.png',
    'Dress pink dengan detail lengan puff, tampil manis dan feminin.',
  ),
  Product(
    'Dress Kuning Summer',
    '190.000',
    'Ukuran: S, M, L',
    'assets/d8.png',
    'Dress kuning cerah cocok untuk musim panas dan suasana liburan.',
  ),
  Product(
    'Dress Putih Elegant',
    '240.000',
    'Ukuran: S, M, L, XL',
    'assets/d9.png',
    'Dress putih elegan yang manis dengan potongan modern.',
  ),
];


final List<Product> akses = [
  Product(
    'Aksesoris Kalung Mutiara',
    '85.000',
    'Ukuran: All Size',
    'assets/ak8.png',
    'Kalung mutiara elegan dengan desain simple, cocok untuk acara formal maupun santai.',
  ),
  Product(
    'Aksesoris Jepit Rambut',
    '45.000',
    'Ukuran: All Size',
    'assets/ak7.png',
    'Jepit rambut cantik berbahan berkualitas, menambah kesan manis pada penampilan.',
  ),
  Product(
    'Aksesoris Anting Bunga',
    '60.000',
    'Ukuran: All Size',
    'assets/ak6.png',
    'Anting bunga dengan desain modern, ringan dipakai, cocok untuk gaya feminim.',
  ),
  Product(
    'Aksesoris Bando Putih',
    '50.000',
    'Ukuran: All Size',
    'assets/ak5.png',
    'Bando putih elegan, nyaman dipakai, cocok dipadukan dengan berbagai gaya outfit.',
  ),
  Product(
    'Aksesoris Set Kalung',
    '110.000',
    'Ukuran: All Size',
    'assets/ak4.png',
    'Satu set kalung mewah dengan detail unik, memberikan kesan anggun dan berkelas.',
  ),
  Product(
    'Aksesoris Jepit Warna',
    '35.000',
    'Ukuran: All Size',
    'assets/ak3.png',
    'Jepit warna-warni lucu, cocok untuk remaja maupun dewasa, menambah gaya kasual.',
  ),
  Product(
    'Aksesoris Jepit Korea',
    '40.000',
    'Ukuran: All Size',
    'assets/ak2.png',
    'Jepit rambut ala Korea, trendy dan kekinian, cocok untuk segala acara santai.',
  ),
];

final List<Product> pants = [
  Product(
    'Celana Jeans Wide Leg',
    '200.000',
    'Ukuran: S, M, L, XL',
    'assets/p1.png',
    'Celana jeans model wide leg yang longgar, nyaman dipakai untuk sehari-hari maupun jalan santai.',
  ),
  Product(
    'Celana Putih Santai',
    '150.000',
    'Ukuran: S, M, L',
    'assets/p3.png',
    'Celana putih dengan bahan ringan, nyaman untuk outfit santai maupun liburan.',
  ),
  Product(
    'Celana Training',
    '140.000',
    'Ukuran: M, L, XL',
    'assets/p4.png',
    'Celana training nyaman berbahan lembut, cocok untuk olahraga maupun daily wear.',
  ),
  Product(
    'Celana Pendek Denim',
    '120.000',
    'Ukuran: S, M, L',
    'assets/p5.png',
    'Celana pendek denim dengan detail rumbai, cocok untuk gaya santai anak muda.',
  ),
  Product(
    'Celana Kulot Panjang',
    '180.000',
    'Ukuran: M, L, XL',
    'assets/p2.png',
    'Celana kulot panjang berbahan jatuh, cocok untuk tampilan casual maupun formal.',
  ),
  Product(
    'Rok Pendek Casual',
    '110.000',
    'Ukuran: S, M, L',
    'assets/p6.png',
    'Rok pendek casual yang manis dan ringan dipakai, cocok untuk jalan santai.',
  ),
  Product(
    'Rok Denim High Waist',
    '160.000',
    'Ukuran: S, M, L, XL',
    'assets/p7.png',
    'Rok denim high waist dengan potongan modern, stylish untuk dipadukan dengan berbagai atasan.',
  ),
];

final List<Product> makeup = [
  Product(
    'Eyeshadow Palette',
    '180.000',
    'Varian: Nude, Pink, Glam',
    'assets/m1.png',
    'Palette eyeshadow dengan warna-warna natural dan pigmented, cocok untuk riasan sehari-hari maupun pesta.',
  ),
  Product(
    'Compact Powder',
    '120.000',
    'Shade: Ivory, Natural, Beige',
    'assets/m2.png',
    'Bedak padat ringan dengan hasil matte dan natural, menyerap minyak berlebih, tahan lama seharian.',
  ),
  Product(
    'Blush On Pink Glow',
    '95.000',
    'Shade: Pink Glow',
    'assets/m3.png',
    'Blush on dengan hasil akhir natural dan segar, mudah dibaurkan untuk tampilan merona alami.',
  ),
  Product(
    'Cushion Foundation',
    '210.000',
    'Shade: 01 Light, 02 Natural',
    'assets/m4.png',
    'Cushion foundation dengan coverage medium, hasil dewy, dan mengandung SPF untuk melindungi kulit.',
  ),
  Product(
    'Lip Tint Glossy',
    '85.000',
    'Varian: Cherry, Rose, Coral',
    'assets/m5.png',
    'Lip tint glossy dengan warna pigmented, ringan di bibir, dan tidak membuat kering.',
  ),
  Product(
    'Eyelash Curler',
    '60.000',
    '1 pcs',
    'assets/m6.png',
    'Penjepit bulu mata ergonomis, mudah digunakan, membuat bulu mata lentik seketika.',
  ),
  Product(
    'Stick Blush Pixi',
    '110.000',
    'Shade: Peach, Pink',
    'assets/m7.png',
    'Blush on stick praktis, creamy, dan mudah dibaurkan dengan jari maupun sponge.',
  ),
  Product(
    'Contour Stick',
    '130.000',
    'Shade: Light, Medium',
    'assets/m8.png',
    'Stick contour dengan tekstur creamy, mudah dibaurkan, cocok untuk shading natural.',
  ),
  Product(
    'Eyeliner Pen',
    '75.000',
    'Warna: Hitam',
    'assets/m9.png',
    'Eyeliner berbentuk pen dengan ujung runcing, mudah digunakan untuk hasil tajam dan presisi.',
  ),
  Product(
    'Mascara Volume',
    '90.000',
    'Warna: Hitam',
    'assets/m10.png',
    'Mascara untuk memberikan efek panjang dan bervolume, tahan lama dan tidak mudah luntur.',
  ),
  Product(
    'Makeup Remover',
    '65.000',
    'Kemasan: 120 ml',
    'assets/m11.png',
    'Pembersih makeup lembut, dapat membersihkan wajah dari makeup waterproof sekalipun.',
  ),
  Product(
    'Bronzer Palette',
    '150.000',
    'Varian: Natural Bronze',
    'assets/m12.png',
    'Bronzer dengan tekstur halus, memberikan efek hangat alami pada wajah.',
  ),
  Product(
    'Lip Gloss Nude',
    '100.000',
    'Shade: Nude Pink',
    'assets/m13.png',
    'Lip gloss ringan dengan hasil glossy natural, tidak lengket, membuat bibir tampak sehat.',
  ),
  Product(
    'Liquid Foundation',
    '195.000',
    'Shade: Light, Natural, Beige',
    'assets/m14.png',
    'Foundation cair dengan hasil natural matte, buildable coverage, dan tahan lama.',
  ),
];


final List<Product> allProducts = [
  ...allData,
  ...allDataList,
  ...dresses,
  ...akses,
  ...pants,
  ...allDataMap["Baju"]!,
  ...allDataMap["Rok"]!,
  ...allDataMap["Dress"]!,
]..shuffle(); // langsung diacak
