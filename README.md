# 🎮 Game Development Tutorial
**Nama:** Malvin Scafi  
**NPM:** 2306152430  
**Kelas:** Game Development

---

## 📌 Riwayat Tutorial
| **Tutorial** | **Tautan**                   |
|--------------|------------------------------|
| Tutorial 2   | [Lihat Tutorial 2](#📘-Tutorial-2) |

---

## 📘 Tutorial 2

## Latihan: Playtest

### 1. Apa saja pesan log yang dicetak pada panel Output?
Pesan yang dicetak di panel Output adalah **"Reached objective!"**, pesan ini muncul karena saat landasan digerakkan ke atas maka objek pesawat `BlueShip` akan ke atas juga dan memasuki `ObjectiveArea` dan akan meenjalankan fungsi untuk mencetak pesan ke console.

### 2. Coba gerakkan landasan ke batas area bawah, lalu gerakkan kembali ke atas hingga hampir menyentuh batas atas. Apa saja pesan log yang dicetak pada panel Output?
Pesan **"Reached objective!"** akan muncul lagi karena ketika landasan turun maka pesawat juga akan turun dan keluar dari `ObjectiveArea` dan ketika dinaikkan kembali maka pesawat akan masuk kembali ke `ObjectiveArea` dan pesan akan dicetak lagi.

### 3. Buka scene MainLevel dengan tampilan workspace 2D. Apakah lokasi scene ObjectiveArea memiliki kaitan dengan pesan log yang dicetak pada panel Output pada percobaan sebelumnya?
Ya, ada kaitannya karena lokasi `ObjectiveArea` menentukan koordinat dimana deteksi tabrakan terjadi dan pesan log hanya muncul ketika pesawat overlap/tumpang tindih dengan posisi `CollisionShape2D` milik `ObjectiveArea` dan jika `ObjectiveArea` dipindahkan ke tempat lain maka pesan log tidak akan muncul saat landasan dinaikkan karena pesawat tidak akan menyentuh `ObjectiveArea` di tempat lainnya.

---

## Latihan: Memanipulasi Node dan Scene

### 1. Scene BlueShip dan StonePlatform sama-sama memiliki sebuah child node bertipe Sprite2D. Apa fungsi dari node bertipe Sprite2D?
Node `Sprite2D` berfungsi untuk menampilkan gambar tekstur 2D pada layar yang dimana node ini memberikan tampilan visual bagi objek game, sehingga pemain dapat melihat bentuk pesawat atau landasan.

### 2. Root node dari scene BlueShip dan StonePlatform menggunakan tipe yang berbeda. BlueShip menggunakan tipe RigidBody2D, sedangkan StonePlatform menggunakan tipe StaticBody2D. Apa perbedaan dari masing-masing tipe node?
* RigidBody2D (BlueShip): adalah benda fisik dinamis yang dipengaruhi oleh gaya fisika, seperti gravitasi, gaya dorong, gesekan, dan tabrakan dengan benda lain. Node ini digunakan agar objek yang bisa bergerak bebas atau jatuh.
* StaticBody2D (StonePlatform): adalah benda fisik statis yang tidak dipengaruhi oleh gaya fisika eksternal seperti gravitasi dan tidak bergerak kecuali dipindahkan secara manual lewat kode/transform.

### 3. Ubah nilai atribut Mass pada tipe RigidBody2D secara bebas di scene BlueShip, lalu coba jalankan scene MainLevel. Apa yang terjadi?
Secara visual maka tidak ada perubahan saat pesawat jatuh ke landasan akan tetap dengan kecepatan yang sama dan mendarat di atas landasan seperti biasa karena sama seperti hukum fisika di dunia nyata, gravitasi di Godot memiliki percepatan yang sama ke semua objek tahuh bebas tanpa peduli berapa besar massanya jadi pesawat bermasa 1kg dan 1000kg akan jatuh dengan kecepatan yang sama dan Landasan `StonePlatform` adalah node bertipe `StaticBody2D` yang dimana benda ini memiliki massa yang dianggap tak terhingga oleh Godot dan karena itu seberat apapun massa `BlueShip` maka tidak akan bisa mendorong ataupun menggerser landasan hanya dari gaya beratnya.

### 4. Ubah nilai atribut Disabled milik node CollisionShape2D pada scene StonePlatform, lalu coba jalankan scene MainLevel. Apa yang terjadi?
Pesawat `BlueShip` akan jatuh melewati landasan dan terus jatuh ke bawah layar, karena ketika `CollisionShape2D` dimatikan maka godot akan menganggap objek tersebut tidak memiliki bentuk padat dan mengakibatkan tidak ada yang menahan pesawat dari gravitasi dan pesawat akan melewati landasan begitu saja.

### 5. Pada scene MainLevel, coba manipulasi atribut Position, Rotation, dan Scale milik node BlueShip secara bebas. Apa yang terjadi pada visualisasi BlueShip di Viewport?
Visualisasi `BlueShip` di Viewport akan berubah sesuai nilai yang diubah:
* *Position:* Pesawat akan berpindah ke koordinat awal yang baru.
* *Rotation:* Pesawat akan miring atau berputar sesuai sudut derajat ynag baru.
* *Scale:* Ukuran pesawat akan membesar atau mengecil.

### 6. Pada scene MainLevel, perhatikan nilai atribut Position node PlatformBlue, StonePlatform, dan StonePlatform2. Mengapa nilai Position node StonePlatform dan StonePlatform2 tidak sesuai dengan posisinya di dalam scene (menurut Inspector) namun visualisasinya berada di posisi yang tepat?
Hal ini terjadi karena adanya konsep *Local Space vs Global Space (Parent-Child Relationship)* yang dimana Nilai `Position` di inspector akan menunjukkan posisi relatih terhadap *Parent Node* nya yakni `PlatformBlue`
* Jika `PlatformBlue` berada di posisi global `(x: 100, y: 500)`.
* Dan `StonePlatform` anaknya berada di posisi lokal `(x: 0, y: 0)`.
* Maka `StonePlatform` akan tampil di layar pada posisi `(100, 500)`.

Nilai di Inspector adalah jarak dari titik pusat *Parent* dan bukan jarak dari titik pojok kiri atas layar *Global Origin*. Inilah penyebab angkanya terlihat salah/kecil padahal objeknya berada jauh di bawah atau samping layar.