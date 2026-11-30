
// 1. Variabel dan Tipe Data
var nama = "Isna Farhah Umami";
var umur = 20;
var mahasiswa = true;

document.write("<h2>JavaScript</h2>");
document.write("<h3>1. Variabel dan Tipe Data</h3>");
document.write("Nama: " + nama + "<br>");
document.write("Umur: " + umur + "<br>");
document.write("Status Mahasiswa: " + mahasiswa + "<br>");

// 2. Array
var data = ["HTML", "CSS", "JavaScript"];

document.write("<h3>2. Array</h3>");

for (var i = 0; i < data.length; i++) {
    document.write(data[i] + "<br>");
}

// 3. Pengendalian Struktur (if else)
var nilai = 85;
var keterangan;

if (nilai >= 75) {
    keterangan = "Lulus";
} else {
    keterangan = "Tidak Lulus";
}

document.write("<h3>3. Percabangan</h3>");
document.write("Nilai: " + nilai + "<br>");
document.write("Keterangan: " + keterangan + "<br>");

// 4. Object
var mahasiswaData = {
    nama: "Isna Farhah Umami",
    jurusan: "Sains Data",
    universitas: "Telkom University Purwokerto"
};

document.write("<h3>4. Object</h3>");
document.write("Nama: " + mahasiswaData.nama + "<br>");
document.write("Jurusan: " + mahasiswaData.jurusan + "<br>");
document.write("Universitas: " + mahasiswaData.universitas + "<br>");

// 5. Function
function tambah(a, b) {
    var hasil = a + b;
    return hasil;
}

var hasilPenjumlahan = tambah(10, 20);

document.write("<h3>5. Function</h3>");
document.write("Hasil penjumlahan 10 + 20 = " + hasilPenjumlahan);
