import 'dart:io';

abstract class Menu {
  int _id;
  String _nama;
  double _harga;
  Menu(this._id, this._nama, this._harga);
  int get id => _id;
  String get nama => _nama;
  double get harga => _harga;
}

mixin PromoMember {
  double _hargaPromo = 0;
  double hitungPromo(int persen, double harga) => harga - (harga * persen / 100);
  double get hargaPromo => _hargaPromo;
  set hargaPromo(double val) => _hargaPromo = val;
}

class Kopi extends Menu with PromoMember {
  String _penyajian;
  Kopi(int id, String nama, double harga, this._penyajian) : super(id, nama, harga);
  String get penyajian => _penyajian;
}

class Pastry extends Menu {
  String _varian;
  Pastry(int id, String nama, double harga, this._varian) : super(id, nama, harga);
  String get varian => _varian;
}

void main() {
  List<Menu> katalog = [];
  int nomor = 1;
  while (true) {
    print('\n-- Kafe Senja --\n(1) Tambah (2) Lihat (3) Hapus');
    stdout.write('Pilih: ');
    switch (stdin.readLineSync()) {
      case '1':
        stdout.write('Jenis (1. Kopi / 2. Pastry): ');
        var j = stdin.readLineSync();
        stdout.write('Nama Menu: '); var nama = stdin.readLineSync() ?? '';
        stdout.write('Harga: '); var harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        if (j == '1') {
          stdout.write('Penyajian (1. Hot / 2. Ice): ');
          var p = stdin.readLineSync();
          String sajian = p == '1' ? 'Hot' : (p == '2' ? 'Ice' : '');
          var kopi = Kopi(nomor, nama, harga, sajian);
          stdout.write('Ada promo member? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            stdout.write('Persen promo: ');
            int pr = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
            if (pr > 0) kopi.hargaPromo = kopi.hitungPromo(pr, harga);
          }
          katalog.add(kopi);
        } else if (j == '2') {
          stdout.write('Varian Rasa: '); var varian = stdin.readLineSync() ?? '';
          katalog.add(Pastry(nomor, nama, harga, varian));
        }
        nomor++;
        print('Menu berhasil ditambahkan');
        break;
      case '2':
        if (katalog.isEmpty) { print('Menu masih kosong'); break; }
        for (int i = 0; i < katalog.length; i++) {
          var item = katalog[i];
          if (item is Kopi) {
            String prm = item.hargaPromo > 0 ? '${item.hargaPromo}' : 'Tidak ada Promo';
            print('${i + 1}. id: ${item.id} | ${item.nama} | ${item.harga} | ${item.penyajian} | $prm');
          } else if (item is Pastry) {
            print('${i + 1}. id: ${item.id} | ${item.nama} | ${item.harga} | ${item.varian}');
          }
        }
        break;
      case '3':
        if (katalog.isEmpty) { print('Menu masih kosong'); break; }
        for (var item in katalog) { print('id: ${item.id} | ${item.nama}'); }
        stdout.write('Masukkan ID hapus: ');
        int idHapus = int.tryParse(stdin.readLineSync() ?? '-1') ?? -1;
        int idx = katalog.indexWhere((e) => e.id == idHapus);
        if (idx == -1) { print('Menu tidak ada dalam list'); }
        else {
          stdout.write('Apakah Anda yakin hapus ${katalog[idx].nama}? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            katalog.removeAt(idx);
            print('Menu berhasil dihapus');
          } else { print('Menu tidak jadi dihapus'); }
        }
        break;
    }
  }
}