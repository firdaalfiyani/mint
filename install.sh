#!/bin/bash

# --- KUSTOMISASI TEMA & TAMPILAN (Cinnamon) ---

# Instal tema, ikon, dan pointer baru.
# Ganti nama paket ini dengan nama tema yang Anda inginkan.
# Contoh ini menggunakan tema Mint-Y-Dark dan ikon Papirus.
echo "Menginstal tema dan ikon..."
sudo apt update
sudo apt install -y mint-themes papirus-icon-theme

# Mengubah tema desktop Cinnamon
echo "Mengatur tema Cinnamon..."
gsettings set org.cinnamon.theme name 'Mint-Y-Dark'

# Mengubah tema ikon
echo "Mengatur tema ikon..."
gsettings set org.cinnamon.desktop.interface icon-theme 'Papirus'

# Mengubah tema kontrol (GTK)
echo "Mengatur tema GTK..."
gsettings set org.cinnamon.desktop.interface gtk-theme 'Mint-Y-Dark'

# Mengubah tema border jendela
echo "Mengatur tema border jendela..."
gsettings set org.cinnamon.desktop.wm.preferences theme 'Mint-Y-Dark'

# Mengubah tema kursor/pointer
echo "Mengatur tema kursor..."
gsettings set org.cinnamon.desktop.interface cursor-theme 'Adwaita'

# --- KUSTOMISASI DESKTOP LAINNYA ---

# Mengatur wallpaper (ganti path file dengan lokasi gambar Anda)
echo "Mengatur wallpaper..."
gsettings set org.cinnamon.desktop.background picture-uri "file:///path/to/your/wallpaper.jpg"

# Mengatur wallpaper agar sesuai dengan layar (contoh: 'zoom', 'stretched', 'spanned')
gsettings set org.cinnamon.desktop.background picture-options 'zoom'

# Menampilkan atau menyembunyikan ikon desktop (contoh: "computer", "home", "trash")
# Untuk menampilkan: gsettings set org.nemo.desktop show-desktop-icons true
# Untuk menyembunyikan: gsettings set org.nemo.desktop show-desktop-icons false
echo "Menampilkan ikon desktop (Komputer, Home, Sampah)..."
gsettings set org.nemo.desktop computer-icon-visible true
gsettings set org.nemo.desktop home-icon-visible true
gsettings set org.nemo.desktop trash-icon-visible true

# --- INSTALASI PERANGKAT LUNAK ---

# Contoh instalasi aplikasi populer
echo "Menginstal perangkat lunak dasar..."
sudo apt install -y firefox neofetch htop git vim

# Membersihkan paket yang tidak lagi diperlukan
echo "Membersihkan sistem..."
sudo apt autoremove -y

echo "Kustomisasi desktop Cinnamon selesai!"
