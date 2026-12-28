# DFP40443 - MK05 Reka Bentuk Pangkalan Data PW1

- **Nama:** NG JIA HUI
- **No. Pendaftaran:** 18DIT25F1015
- **Kelas:** SW4_G2

## Struktur Pangkalan Data (`lab_loan`)

- `categories`
- `equipment`
- `loans`
- `loan_items` (hubungan M:N antara `loans` dan `equipment`)
- `maintenance` (kunci asing `equipment_id` merujuk `equipment.equipment_id`)

## Bahagian 3: Latihan Formatif

1. **Tujuan Jadual Perantaraan `loan_items` (Hubungan M:N)**
   - Membolehkan satu pinjaman (`loans`) memuatkan banyak peralatan (`equipment`) dan satu peralatan dipinjam dalam banyak pinjaman tanpa pertindihan data atau lajur berulang.

2. **Kesan Kekangan Kunci Asing (`FOREIGN KEY`) dan `ON DELETE RESTRICT`**
   - Menghalang rekod induk (contohnya `equipment` yang masih dirujuk oleh `loan_items` atau `maintenance`) dipadam secara tidak sengaja bagi menjaga integriti rujukan.

3. **Kepentingan Eksport `.sql` dan Gambar Rajah ERD**
   - Fail `.sql` menyimpan struktur serta data sebenar untuk pemulihan dan semakan semula, manakala ERD PDF mendokumentasikan entiti, atribut, kekardinalan, dan hubungan antara lima jadual.