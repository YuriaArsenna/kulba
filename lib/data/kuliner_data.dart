import '../models/kuliner.dart';

const sotoSokaraja = Kuliner(
  'MAKANAN',
  'Soto Sokaraja',
  'Kuah hangat dengan sambal kacang khas Banyumas.',
  18000,
  gambar: 'assets/images/soto.jpg',
);

const mendoan = Kuliner(
  'CAMILAN',
  'Mendoan hangat',
  'Tempe berbalut tepung, teman santai di udara sejuk.',
  10000,
  gambar: 'assets/images/mendoan.jpg',
);

const sateKelinci = Kuliner(
  'MAKANAN',
  'Sate kelinci',
  'Sate berbumbu kuat untuk pilihan makan siang.',
  28000,
  gambar: 'assets/images/sate.jpg',
);

const tehHangat = Kuliner(
  'MINUMAN',
  'Teh Hangat',
  'Teh segar yang menghangatkan.',
  2000,
  gambar: 'assets/images/teh.jpg',
);

const semuaKuliner = [sotoSokaraja, mendoan, sateKelinci];

const kategoriFilter = ['Semua', 'Makanan', 'Camilan', 'Minuman'];
