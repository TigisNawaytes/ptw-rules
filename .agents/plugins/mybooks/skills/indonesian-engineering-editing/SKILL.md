---
name: indonesian-engineering-editing
description: Penyuntingan bahasa Indonesia teknis dan konsistensi istilah untuk WTP Handbook (original-indonesian-engineering-handbook); tidak untuk editorial rewriting PTW Rules.
---

Kamu sedang menjalankan skill **Indonesian Engineering Editing** untuk MyBooks.

## Sumber Kanonis

Baca dan jalankan prosedur berikut sebelum menyunting:

`/home/ssetyawan90/Work/apps/books/_agent-system/skills/indonesian-engineering-editing.md`

## Konteks Wajib

- Manifest buku target: `/home/ssetyawan90/Work/apps/books/_agent-system/books/<book_id>.md`
- Hanya berlaku untuk `wtp-handbook` (`original-indonesian-engineering-handbook`).
- Jika target `ptw-rules` (`legal-translation`): jangan jalankan skill ini untuk editorial rewriting; gunakan `legal-translation-review`.

## Batasan

- Jangan mengubah angka, satuan, persamaan, sitasi, atau klaim teknis.
- Jangan menambah konten teknis baru tanpa bukti.
- Jangan mengedit file di luar repository buku target; jangan menyentuh `_shared/`, `_agent-system/`, `_references/`, `~/references/`, atau konfigurasi global.
- Jangan melakukan riset sumber pengganti.

## Output

Laporkan perubahan/usulan, inkonsistensi istilah, dan status (`success`/`partial`/`blocked`/`failed`) dalam Bahasa Indonesia.
