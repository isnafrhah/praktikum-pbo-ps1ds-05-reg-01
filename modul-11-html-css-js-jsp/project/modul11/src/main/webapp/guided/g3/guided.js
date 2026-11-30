
var nama = "Isna Farhah Umami";
var umur = 20;
var mahasiswa = true;

console.log(nama);
console.log(umur);
console.log(mahasiswa);

var buah = ["Apel", "Jeruk", "Mangga"];

console.log(buah);
console.log(buah[0]);

var nilai = 85;

if (nilai >= 80) {
    console.log("Nilai A");
} else {
    console.log("Nilai B");
}

var angka = 1;

while (angka <= 3) {
    console.log(angka);
    angka++;
}

var nomor = 1;

do {
    console.log(nomor);
    nomor++;
} while (nomor <= 3);

for (var i = 1; i <= 5; i++) {
    console.log(i);
}

var data = {
    nama: "Isna",
    jurusan: "Data Science",
    universitas: "Telkom University Purwokerto"
};

console.log(data.nama);
console.log(data.jurusan);

var mahasiswa2 = {
    nama: "Isna",
    alamat: {
        kota: "Banyumas",
        provinsi: "Jawa Tengah"
    }
};

console.log(mahasiswa2.alamat.kota);

var orang = {
    nama: "Isna"
};

var mahasiswa3 = Object.create(orang);
mahasiswa3.jurusan = "Data Science";

console.log(mahasiswa3.nama);
console.log(mahasiswa3.jurusan);

function salam() {
    console.log("Selamat datang");
}

salam();

function tambah(a, b) {
    return a + b;
}

console.log(tambah(10, 5));

function perkalian(a, b) {
    return a * b;
}

function hitung() {
    console.log(perkalian(4, 5));
}

hitung();
