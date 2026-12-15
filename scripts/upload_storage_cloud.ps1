# Upload gambar demo dari assets/ ke bucket Supabase Storage (cloud).
# Pakai service-role key (Dashboard > Project Settings > API). JANGAN di-commit.
#   $env:SUPABASE_SERVICE_ROLE_KEY = '<key>'
#   powershell -File scripts/upload_storage_cloud.ps1
$ErrorActionPreference = 'Stop'
$base = 'https://wcftlyslgkyqhmdbijfu.supabase.co'
$key = $env:SUPABASE_SERVICE_ROLE_KEY
if (-not $key) { throw 'Set $env:SUPABASE_SERVICE_ROLE_KEY dulu.' }
$root = Split-Path -Parent $PSScriptRoot

$files = @(
  @('menu-foto',      'assets/images/foto/ayam_bakar.jpg'),
  @('menu-foto',      'assets/images/foto/soto.jpg'),
  @('menu-foto',      'assets/images/foto/pecel.jpg'),
  @('menu-foto',      'assets/images/foto/bandeng.jpg'),
  @('menu-foto',      'assets/images/foto/gado_gado.jpg'),
  @('ahli-gizi-foto', 'assets/images/foto/ahli_sari.jpg'),
  @('ahli-gizi-foto', 'assets/images/foto/ahli_dimas.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/artikel_protein.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/artikel_prasmanan.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/artikel_laktosa.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/artikel_olahraga.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/detail_hero.jpg'),
  @('artikel-gambar', 'assets/images/nutrisight/detail_piring.jpg'),
  @('ebook',          'assets/images/promo/ebook_cover.jpg'),
  @('promo',          'assets/images/promo/testimoni_rania.jpg')
)
# PDF e-book (opsional): taruh di assets/ebook/panduan-makan-sehat-kantin-its.pdf
$pdf = Join-Path $root 'assets/ebook/panduan-makan-sehat-kantin-its.pdf'
if (Test-Path $pdf) { $files += ,@('ebook', 'assets/ebook/panduan-makan-sehat-kantin-its.pdf') }

foreach ($f in $files) {
  $bucket = $f[0]; $path = Join-Path $root $f[1]; $name = Split-Path -Leaf $path
  $mime = if ($name -like '*.pdf') { 'application/pdf' } else { 'image/jpeg' }
  $code = curl.exe -s -o NUL -w '%{http_code}' -X POST "$base/storage/v1/object/$bucket/$name" `
    -H "Authorization: Bearer $key" -H "apikey: $key" -H 'x-upsert: true' `
    -H "Content-Type: $mime" --data-binary "@$path"
  Write-Host "$bucket/$name -> $code"
}
