class Kendaraan {
  // Properti dengan keyword 'late' - akan diinisialisasi nanti
  late String platNomor;

  // Properti biasa
  String merk = '';
  String model = '';

  // Properti dengan Nullable Type - bisa bernilai null
  int? tahunProduksi;

  // Constructor
  Kendaraan(this.merk, this.model, this.tahunProduksi);

  // Method untuk menampilkan data kendaraan dengan penanganan nilai Null
  void tampilkanData() {
    print("==========================================");
    print("Data Kendaraan");
    print("==========================================");
    print("Merk: $merk");
    print("Model: $model");
    print("Plat Nomor: $platNomor");

    // Safe access untuk tahunProduksi yang bisa null
    if (tahunProduksi != null) {
      print("Tahun Produksi: $tahunProduksi");
      print("Umur Kendaraan: ${DateTime.now().year - tahunProduksi!} tahun");
    } else {
      print("Tahun Produksi: Tidak diketahui");
    }

    print("==========================================\n");
  }

  // Method untuk mengatur plat nomor (karena menggunakan late)
  void setPlatNomor(String plat) {
    platNomor = plat;
  }
}

void main() {
  // Membuat 3 kendaraan

  // Kendaraan 1
  Kendaraan kendaraan1 = Kendaraan("Toyota", "Avanza", 2020);
  kendaraan1.setPlatNomor("B 1234 ABC");
  kendaraan1.tampilkanData();

  // Kendaraan 2
  Kendaraan kendaraan2 = Kendaraan("Honda", "Civic", 2022);
  kendaraan2.setPlatNomor("B 5678 XYZ");
  kendaraan2.tampilkanData();

  // Kendaraan 3 - tahunProduksi null
  Kendaraan kendaraan3 = Kendaraan("Daihatsu", "Gran Max", null);
  kendaraan3.setPlatNomor("B 9999 DEF");
  kendaraan3.tampilkanData();
}
