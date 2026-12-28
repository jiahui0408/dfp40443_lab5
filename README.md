# DFP40443 - MK05 Reka Bentuk Pangkalan Data PW1

- **Nama:** NG JIA HUI
- **No. Pendaftaran:** 18DIT25F1015
- **Kelas:** SW4_G2

## Struktur Pangkalan Data (`lab_loan`)

- `categories` (`id`, `name`)
- `equipment` (`id`, `category_id`, `code`, `name`, `quantity`, `status`)
- `loans` (`id`, `borrower_name`, `staff_no`, `loan_date`, `due_date`, `returned_at`, `status`)
- `loan_items` (`loan_id`, `equipment_id`, `quantity`)
- `maintenance` (`id`, `equipment_id`, `maintenance_date`, `issue_desc`, `cost`, `status`)

## Bahagian 3: Latihan Formatif

1. **Beza `ON DELETE CASCADE` dan `RESTRICT` serta Penggunaan Kedua-duanya dalam `loan_items`**
   - `ON DELETE CASCADE` memadamkan baris anak secara automatik apabila baris induk dipadam; `RESTRICT` menyekat pemadaman induk jika masih ada baris anak yang merujuk. `loan_items` menggunakan `CASCADE` pada `loan_id` supaya rekod item pinjaman tidak yatim jika pinjaman dibuang, dan `RESTRICT` pada `equipment_id` supaya peralatan yang masih direkodkan tidak terpadam secara tidak sengaja.

2. **Mengapa Jadual `borrowings` Melanggar 1NF dan 3NF, serta Reka Bentuk yang Lebih Baik**
   - Melanggar **1NF** jika menyimpan berbilang item/kod dalam satu lajur atau kumpulan berulang; melanggar **3NF** jika menyimpan atribut bergantung transitif (contohnya nama kategori atau butiran peralatan yang bergantung pada ID peralatan, bukan kunci utama pinjaman). Reka bentuk lebih baik ialah memecahkannya kepada `loans`, `equipment`, dan jadual penghubung `loan_items`.

3. **Mengapa `VARCHAR(255)` untuk Cincangan Kata Laluan dan `DECIMAL` untuk Harga**
   - `VARCHAR(255)` menampung panjang output algoritma pencincangan moden (seperti `password_hash()` / bcrypt / Argon2) tanpa terpotong. `DECIMAL` menyimpan nilai perpuluhan tepat secara perpuluhan asas (bukan apungan binari), mengelakkan ralat pembundaran pada harga dan kos.