## Daffa Syahrandy Husain  `2409116069`

#### Tampilan awal ketika aplikasi web dijalankan

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/4357287e-a029-4222-85af-5d93dddf30c5" />


#### Fitur Searching
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/a08037cd-27a3-4db8-91ab-aabdf2147ab6" />

Fitur searching memungkinkan pengguna untuk mencari produk berdasarkan nama secara real-time.

State pencarian disimpan dalam variabel:

String searchQuery = '';

Variabel ini berada di dalam StatefulWidget karena nilainya dapat berubah sesuai input pengguna.

Ketika user mengetik di dalam TextField, callback `onChanged` akan dijalankan:

onChanged: (value) {
  setState(() {
    searchQuery = value;
  });
}

`setState()` digunakan untuk memberi tahu Flutter bahwa nilai state telah berubah dan widget perlu dibangun ulang. Setiap kali user mengetik satu karakter, halaman akan melakukan rebuild.

Proses filtering dilakukan menggunakan method `where()` pada List:

products.where((product) {
  return product.name
    .toLowerCase()
    .contains(searchQuery.toLowerCase());
}).toList();

1. `where()` digunakan untuk menyaring elemen dari List berdasarkan kondisi tertentu.
2. `product.name.toLowerCase()` mengubah nama produk menjadi huruf kecil.
3. `searchQuery.toLowerCase()` mengubah input user menjadi huruf kecil.
4. `contains()` memeriksa apakah nama produk mengandung teks yang diketik.
5. `.toList()` mengubah hasil filtering menjadi List baru.

Penggunaan `toLowerCase()` bertujuan agar pencarian tidak bersifat case-sensitive.

Hasil filtering disimpan dalam `filteredProducts` dan digunakan sebagai sumber data pada `ListView.builder()`.

Karena proses filtering dilakukan di dalam method `build()`, maka setiap kali `setState()` dipanggil, data akan difilter ulang berdasarkan nilai terbaru dari `searchQuery`. Inilah yang membuat fitur searching bekerja secara real-time tanpa perlu tombol submit.

# Fitur Filtering

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/c0b50d78-5b61-413e-a80a-30a94ec81721" />

Fitur filtering digunakan untuk menyaring produk berdasarkan kategori yang dipilih oleh pengguna. State kategori disimpan dalam variabel:

String selectedCategory = 'All';

Nilai awal diatur menjadi "All" agar semua produk ditampilkan ketika aplikasi pertama kali dibuka.

Filtering dilakukan menggunakan widget `DropdownButtonFormField`, yang memungkinkan user memilih kategori tertentu. Ketika kategori dipilih, callback `onChanged` akan dijalankan:

onChanged: (value) {
  setState(() {
    selectedCategory = value!;
  });
}

Pemanggilan `setState()` menyebabkan widget dibangun ulang sehingga proses filtering dijalankan kembali dengan nilai kategori terbaru.

Filtering dilakukan menggunakan method `where()` pada List produk:

final matchesCategory =
    selectedCategory == 'All' ||
    product.category == selectedCategory;

1. Jika kategori yang dipilih adalah "All", maka semua produk akan ditampilkan.
2. Jika kategori tertentu dipilih, maka hanya produk dengan kategori yang sama yang akan ditampilkan.

Kondisi filtering kategori kemudian digabungkan dengan filtering pencarian menggunakan operator logika AND (`&&`):

return matchesSearch && matchesCategory;

Produk hanya akan ditampilkan jika memenuhi kedua kondisi:
- Sesuai dengan teks pencarian
- Sesuai dengan kategori yang dipilih

# Hitung Harga Otomatis

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/15e8cf05-b26d-4424-ac75-512a00c001bc" />

Di aplikasi ini, total harga di keranjang tidak disimpan sebagai variabel biasa, tetapi dihitung otomatis setiap kali dibutuhkan. Jadi totalnya selalu mengikuti isi keranjang terbaru.

Di dalam class CartItem, ada getter seperti ini:

double get totalPrice => product.price * quantity;

Bagian ini berfungsi untuk menghitung total harga satu produk saja. Misalnya harga barang 2 juta dan quantity 3, maka total untuk item itu adalah 6 juta. Karena ini menggunakan getter, nilainya tidak disimpan, tapi langsung dihitung saat dipanggil.

Lalu untuk menghitung total seluruh keranjang, ada getter di CartModel:

double get totalPrice {
  return _items.values.fold(
    0.0,
    (sum, item) => sum + item.totalPrice,
  );
}

Cara kerjanya sederhana. Semua item yang ada di Map _items diambil, lalu dijumlahkan satu per satu menggunakan fold(). Nilai awalnya 0.0, kemudian setiap item ditambahkan ke total sebelumnya sampai semua item selesai dijumlahkan.
