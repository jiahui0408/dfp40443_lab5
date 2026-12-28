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

2. **Analisis Jadual `borrowings(id, student_no, student_phone, item1, item2)` (1NF & 3NF)**
   - **Pelanggaran 1NF:** Lajur `item1` dan `item2` ialah kumpulan berulang (*repeating groups*) yang memecahkan item pinjaman kepada lajur berasingan dan menyukarkan penambahan bilangan item.
   - **Pelanggaran 3NF:** Lajur `student_phone` bergantung secara transitif kepada `student_no` (bukan bergantung terus kepada kunci utama `id`), menyebabkan kebergantungan transitif dan potensi ketidakkonsistenan data.
   - **Reka bentuk yang lebih baik:**
     - `students` (`id`, `student_no`, `name`, `student_phone`) — menyimpan maklumat pelajar
     - `equipment` (`id`, `category_id`, `code`, `name`, `quantity`, `status`)
     - `loans` (`id`, `student_id`, `loan_date`, `due_date`, `returned_at`, `status`)
     - `loan_items` (`loan_id`, `equipment_id`, `quantity`)

3. **Mengapa `VARCHAR(255)` untuk Cincangan Kata Laluan dan `DECIMAL` untuk Harga**
   - `VARCHAR(255)` menampung panjang output algoritma pencincangan moden (seperti `password_hash()` / bcrypt / Argon2) tanpa terpotong. `DECIMAL` menyimpan nilai perpuluhan tepat secara perpuluhan asas (bukan apungan binari), mengelakkan ralat pembundaran pada harga dan kos.