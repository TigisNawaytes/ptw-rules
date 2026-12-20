---
name: legal-translation-review
description: Review read-only source-to-translation untuk buku terjemahan hukum/regulasi MyBooks (PTW Rules) — kesetiaan makna hukum, modal verb, terminologi, struktur/penomoran, omission/addition, ambiguitas, pelaporan kualitas; tanpa interpretasi atau opini legal.
---

Kamu sedang menjalankan skill **Legal Translation Review** untuk MyBooks.

## Sumber Kanonis

Baca dan jalankan prosedur berikut sebelum mereview:

`/home/ssetyawan90/Work/apps/books/_agent-system/skills/legal-translation-review.md`

## Konteks Wajib

- Manifest buku target: `/home/ssetyawan90/Work/apps/books/_agent-system/books/<book_id>.md`
- Hanya berlaku untuk buku dengan `Metodologi editorial: legal-translation` (`ptw-rules`).
- Konvensi kanonis: `ptw-rules/index.qmd` (callout "Panduan Membaca & Konvensi Terjemahan").
- Teks/rujukan sumber asli yang tersedia; bila tidak tersedia tandai gap.

## Batasan

- **Dilarang** interpretasi hukum, opini legal, atau menyatakan keabsahan dokumen.
- **Dilarang** paraphrasing bebas/penulisan ulang editorial/penambahan atau penghilangan ketentuan.
- Review read-only: jangan mengedit file; sampaikan temuan.
- Jangan mengarang isi sumber, nomor pasal, atau nomor halaman.
- Periksa modal verb `shall`, `must`, `should`, `may`, `can`, `shall not`, `must not` dan bentuk proyek; jangan menganggapnya dapat dipertukarkan.

## Output

Laporkan coverage, temuan per kategori (legal meaning, modal verb, terminology, structure/numbering, omission, unsupported addition, ambiguity), lokasi, severity, rekomendasi, item untuk keputusan manusia, dan status (`success`/`partial`/`blocked`/`failed`) dalam Bahasa Indonesia.
