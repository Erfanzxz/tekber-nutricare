# Figma → Flutter workflow

Link Figma ada di chat grup (milik kelompok lain; akses lewat share, tidak dicantumkan di repo public).

Status: Claude belum terhubung ke Figma (tidak ada Figma MCP di sesi ini). Sebelum develop UI apa pun:

1. Pasang Figma MCP di Claude Code: `claude mcp add --transport http figma https://mcp.figma.com/mcp`, lalu `/mcp` untuk login. Akun Figma yang dipakai harus punya akses view ke file di atas.
2. Putuskan 5 halaman CRUD (tugas Nana & Erpan, deadline 21 Nov 20:00) dan catat di tabel bawah beserta node-id Figma.
3. Untuk tiap halaman: ambil frame via Figma MCP (screenshot + design tokens: warna, tipografi, spacing), taruh token di `lib/core/theme.dart`, lalu bangun widget.

## Halaman yang akan dibangun (isi setelah diputuskan)
| # | Halaman | Tabel Supabase | CRUD | Figma node-id |
|---|---|---|---|---|
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 | | | | |
