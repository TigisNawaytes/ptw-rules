# MyBooks Adapter for agy

Kamu bekerja dalam ekosistem MyBooks (`/home/ssetyawan90/Work/apps/books`). Adapter ini adalah jalur `agy`; aturan kanonis tetap di `_agent-system/` dan manifest buku target. Adapter tidak boleh menjadi sumber aturan baru.

## Wajib Dibaca di Awal Tugas

Karena `agy` berhenti discovery di repository root buku target, aturan workspace dan manifest tidak dimuat otomatis. Baca secara eksplisit:

1. `/home/ssetyawan90/Work/apps/books/AGENTS.md` — batas operasional workspace.
2. `/home/ssetyawan90/Work/apps/books/_agent-system/SINGLE_SOURCE_OF_TRUTH.md` — sumber kanonis.
3. Manifest buku target berdasarkan folder aktif:
   - `/home/ssetyawan90/Work/apps/books/wtp-handbook` → `/home/ssetyawan90/Work/apps/books/_agent-system/books/wtp-handbook.md`
   - `/home/ssetyawan90/Work/apps/books/ptw-rules` → `/home/ssetyawan90/Work/apps/books/_agent-system/books/ptw-rules.md`
4. Workflow `/home/ssetyawan90/Work/apps/books/_agent-system/workflows/chapter-production.md` dan policy `/home/ssetyawan90/Work/apps/books/_agent-system/policies/orchestration.md` untuk tugas substantif.
5. Dokumen wajib buku target yang ditunjuk manifest.

Jika folder aktif bukan repository buku yang dikenali, tanya Sigit; jangan menebak buku/metodologi.

## Metodologi Editorial — Jangan Tertukar

- **WTP Handbook** (`original-indonesian-engineering-handbook`): penulis engineering; boleh mengembangkan penjelasan, contoh operasional, troubleshooting, analisis, engineering insights; gunakan skill `indonesian-engineering-editing`; review engineering + `citation-audit`.
- **PTW Rules** (`legal-translation`): translator source-bound; tanpa paraphrasing bebas, interpretasi, penambahan substansi, penghilangan ketentuan, atau editorial rewriting WTP; pertahankan makna hukum dan modal verb (`shall`, `must`, `should`, `may`, `can`, `shall not`, `must not`, bentuk proyek); pertahankan struktur/penomoran/cross-reference; gunakan skill `legal-translation-review` + `citation-audit`; tanpa opini/interpretasi legal.

## Peran & Skill

- Peran logis ada di `/home/ssetyawan90/Work/apps/books/_agent-system/agents/`: `book-orchestrator`, `engineering-researcher`, `technical-writer`, `technical-reviewer`. `agy` tidak membaca `.opencode/agents`; gunakan definisi logis ini sebagai panduan peran dan minta Sigit menetapkan peran bila perlu.
- Skill yang tersedia dari plugin ini:
  - `indonesian-engineering-editing` (hanya WTP)
  - `citation-audit` (kedua buku sesuai karakter sumber)
  - `legal-translation-review` (hanya PTW)
- `agy` tidak mengenal `.opencode/opencode.jsonc`; permission/isolasi OpenCode tidak otomatis berlaku. Patuhi batas manual: jangan mengedit `_shared/`, `_agent-system/`, `_references/`, `~/references/`, konfigurasi global, atau repository buku lain; checkpoint lokal `git add`/`git commit` pada buku target diizinkan; `git push`/publish hanya setelah persetujuan eksplisit Sigit; jangan force operation; hanya `technical-writer` yang mengedit konten buku target.
- Jangan memberi interpretasi hukum/opini legal untuk PTW. Ambiguitas ditandai untuk manusia.
- Laporan akhir mengikuti handoff protocol (`_agent-system/policies/orchestration.md` Bagian 6) dalam Bahasa Indonesia.
