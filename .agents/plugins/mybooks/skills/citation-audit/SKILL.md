---
name: citation-audit
description: Audit keterlacakan sitasi/rujukan untuk buku MyBooks — bukti teknis/klasifikasi nilai (WTP) atau klausul/halaman sumber, penomoran, catatan, dan pemisahan penjelasan tambahan (PTW); tanpa opini legal.
---

Kamu sedang menjalankan skill **Citation Audit** untuk MyBooks.

## Sumber Kanonis

Baca dan jalankan prosedur berikut sebelum mengaudit:

`/home/ssetyawan90/Work/apps/books/_agent-system/skills/citation-audit.md`

## Konteks Wajib

- Manifest buku target: `/home/ssetyawan90/Work/apps/books/_agent-system/books/<book_id>.md`
- Fokus audit mengikuti metodologi manifest:
  - WTP: keterlacakan klaim/nilai/sitasi, klasifikasi 9 nilai numerik, register verifikasi.
  - PTW: keterlacakan ke klausul/halaman sumber, rujukan silang/penomoran, `[Catatan: ...]`, pemisahan penjelasan tambahan; tanpa opini legal; tidak menggantikan `legal-translation-review`.

## Batasan

- Audit read-only: jangan mengedit file.
- Jangan mengarang nomor halaman/section/pasal/sitasi.
- Jangan mengubah substansi teknis/hukum.
- Jangan melakukan riset sumber pengganti; catat gap.

## Output

Laporkan klaim/rujukan tanpa sumber, ketidaklengkapan/inkonsistensi, item **Perlu verifikasi**, gap ketersediaan sumber, dan status (`success`/`partial`/`blocked`/`failed`) dalam Bahasa Indonesia.
