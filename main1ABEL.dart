import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Penyimpanan data katalog menggunakan konsep polymorphism
List<Produk> katalog = [];
// Variabel auto-increment untuk ID produk[cite: 2]
int nomor = 1;

void main() {
  // Perulangan menu utama berjalan terus
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3/4): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      case '4':
        print('Program Selesai.');
        return;
      default:
        print('Pilihan tidak valid. Silakan pilih 1, 2, 3, atau 4.');
    }
    print(''); // Baris kosong pemisah agar tampilan konsol rapi
  }
}

// Fungsi menampilkan menu utama
void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('(1) Tambah Produk');
  print('(2) Lihat Produk');
  print('(3) Hapus Produk');
  print('(4) Exit');
}

// Fungsi Menu 1: Tambah Produk
void tambahproduk() {
  print('\n--Tambah Produk--');
  print('(1) Produk Susu Steril');
  print('(2) Produk Susu UHT');
  stdout.write('Pilih jenis produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // Opsi 1: Susu Steril[cite: 3]
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    // 1. Validasi Input Harga (harus angka)
    stdout.write('Masukkan Harga Produk: ');
    double? harga = double.tryParse(stdin.readLineSync() ?? '');
    if (harga == null) {
      print('Error: Input harga harus berupa angka! Proses dibatalkan.');
      return; // Menghentikan fungsi tambahproduk() dan kembali ke menu utama
    }

    print('Pilih Kemasan:');
    print('1. Kaca');
    print('2. Kaleng');
    stdout.write('Masukkan pilihan kemasan (1/2): ');
    String? pilihKemasan = stdin.readLineSync();

    // Konversi kemasan: 1 = 'Kaca', 2 = 'Kaleng', lainnya = ''
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    // Logika Diskon[cite: 3, 4]
    // 2. Validasi Input Diskon (harus angka jika memilih 'ya')
    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String adaDiskon = (stdin.readLineSync() ?? '').toLowerCase();

    int persenDiskon = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (angka tanpa %): ');
      int? inputDiskon = int.tryParse(stdin.readLineSync() ?? '');
      if (inputDiskon == null) {
        print('Error: Input diskon harus berupa angka! Proses dibatalkan.');
        return; // Menghentikan fungsi tambahproduk() dan kembali ke menu utama
      }
      persenDiskon = inputDiskon;
    }

    // Buat objek Produksususteril[cite: 3]
    Produksususteril susuSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Hitung dan simpan harga diskon jika persen > 0[cite: 3, 4]
    if (persenDiskon > 0) {
      double hasilDiskon = susuSteril.hargaDiskon(persenDiskon, harga);
      susuSteril.sethargadiskon = hasilDiskon;
    }

    katalog.add(susuSteril);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    // Opsi 2: Susu UHT[cite: 3]
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    // 1. Validasi Input Harga (harus angka)
    stdout.write('Masukkan Harga Produk: ');
    double? harga = double.tryParse(stdin.readLineSync() ?? '');
    if (harga == null) {
      print('Error: Input harga harus berupa angka! Proses dibatalkan.');
      return; // Menghentikan fungsi tambahproduk() dan kembali ke menu utama
    }

    stdout.write('Masukkan Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    // Buat objek Produksusuuht[cite: 3]
    Produksusuuht susuUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susuUht);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak valid.');
  }
}

// Fungsi Menu 2: Lihat Produk[cite: 3, 4]
void lihatproduk() {
  print('\n--Daftar Produk--');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  for (int i = 0; i < katalog.length; i++) {
    Produk element = katalog[i];
    int noUrut = i + 1;

    if (element is Produksususteril) {
      String infoDiskon = element.gethargadiskon > 0
          ? '${element.gethargadiskon}'
          : 'Tidak ada Diskon';

      print(
        '$noUrut. id: ${element.getid} | nama produk : ${element.getnama} | harga : ${element.getharga} | kemasan : ${element.getkemasan} | diskon = $infoDiskon',
      );
    } else if (element is Produksusuuht) {
      print(
        '$noUrut. id: ${element.getid} | nama produk : ${element.getnama} | harga : ${element.getharga} | rasa : ${element.getrasa}',
      );
    }
  }
}

// Fungsi Menu 3: Hapus Produk[cite: 3, 4]
void hapusproduk() {
  // Panggil lihatproduk terlebih dahulu[cite: 3, 4]
  lihatproduk();

  // Proses hapus hanya berjalan jika katalog tidak kosong[cite: 3, 4]
  if (katalog.isEmpty) {
    return;
  }

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int? targetId = int.tryParse(stdin.readLineSync() ?? '');

  // Pencarian produk berdasarkan getid di dalam katalog (bukan indeks langsung)[cite: 3, 4]
  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == targetId) {
      indexDitemukan = i;
      break;
    }
  }

  // Validasi jika ID tidak ditemukan[cite: 3, 4]
  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
  } else {
    String namaProduk = katalog[indexDitemukan].getnama;
    stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
    String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

    if (konfirmasi == 'ya') {
      katalog.removeAt(indexDitemukan);
      print('Produk berhasil dihapus');
    } else {
      print('Produk tidak jadi dihapus');
    }
  }
}