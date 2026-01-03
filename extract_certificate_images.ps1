# PowerShell script to extract certificate images from PDF
# Requires: ImageMagick or Poppler tools

Write-Host "Certificate Image Extraction Script" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""

$pdfFile = "All 6 certificate_merged.pdf"
$outputDir = "images/certificates"

# Create certificates directory if it doesn't exist
if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
    Write-Host "Created directory: $outputDir" -ForegroundColor Yellow
}

Write-Host "To extract certificate images from PDF, you have two options:" -ForegroundColor Cyan
Write-Host ""
Write-Host "Option 1: Using ImageMagick (Recommended)" -ForegroundColor Yellow
Write-Host "1. Install ImageMagick from: https://imagemagick.org/script/download.php"
Write-Host "2. Run this command in PowerShell:"
Write-Host "   magick `"$pdfFile`" -density 300 `"$outputDir/certificate-%d.jpg`"" -ForegroundColor White
Write-Host ""
Write-Host "Option 2: Using Online Tools" -ForegroundColor Yellow
Write-Host "1. Go to: https://www.ilovepdf.com/pdf-to-jpg"
Write-Host "2. Upload your PDF file"
Write-Host "3. Extract all pages as JPG"
Write-Host "4. Save each certificate as:" -ForegroundColor White
Write-Host "   - certificate-1.jpg (n8n Course)"
Write-Host "   - certificate-2.jpg (API Authentication)"
Write-Host "   - certificate-3.jpg (Soft Skills)"
Write-Host "   - certificate-4.jpg (Full Stack)"
Write-Host "   - certificate-5.jpg (Gemini)"
Write-Host "   - certificate-6.jpg (Generative AI)"
Write-Host ""
Write-Host "After extracting, place the images in: $outputDir" -ForegroundColor Green
Write-Host ""

# Check if ImageMagick is installed
$magickPath = Get-Command magick -ErrorAction SilentlyContinue
if ($magickPath) {
    Write-Host "ImageMagick found! Extracting images..." -ForegroundColor Green
    & magick "$pdfFile" -density 300 "$outputDir/certificate-%d.jpg"
    Write-Host "Extraction complete! Images saved to: $outputDir" -ForegroundColor Green
} else {
    Write-Host "ImageMagick not found. Please use one of the options above." -ForegroundColor Yellow
}

