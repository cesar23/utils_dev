#!/bin/bash

# Ruta del archivo .bashrc
BASHRC_PATH="$HOME/.bashrc"

# Respaldo del archivo original si existe
if [ -f "$BASHRC_PATH" ]; then
    cp "$BASHRC_PATH" "$BASHRC_PATH.bak"
    echo "Se ha creado un respaldo en $BASHRC_PATH.bak"
fi

echo "" > $BASHRC_PATH

# Escribir el nuevo contenido en .bashrc
cat > "$BASHRC_PATH" << 'EOF'
curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/master/scripts/ubuntu/util_linux.sh | bash


# ======================================
# 1. Instalacion para el usuario ✅
# ======================================
## ========== 1. configurar bashrc
curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/master/dotfiles/bashrc/bashrc_linux_install.sh | bash

## ========== 2. descargar: [libs_shell] en el Home
curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/master/dotfiles/bashrc/update_libs_shell.sh | bash



# ======================================
# 2. Utilizarios Nvim y batcat (Opcional)
# ======================================
curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/refs/heads/master/binarios/linux/nvim/ubuntu_user_nvim_instalation.sh | bash

curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/master/binarios/linux/batcat/setup_bat.sh| bash

# =====================================================================
# Fix errore de salto  (Opcional)
# =====================================================================

# ::: opcion 1 - con (dos2unix)
sudo apt install dos2unix && \
 find /home/cesar/libs_shell/ -type f -name "*.sh" -exec dos2unix {} \;
# ::: opcion 2 - con (sed)
find /home/cesar/libs_shell/ -type f -name "*.sh" -exec sed -i 's/\r//' {} \;
# o relative
find ~/libs_shell/ -type f -name "*.sh" -exec sed -i 's/\r//' {} \;



# recargar
source ~/.bashrc

## --------- opcion con root
curl -sSL https://raw.githubusercontent.com/cesar23/utils_dev/master/dotfiles/bashrc/bashrc_linux_install.sh | sudo bash
EOF

echo "✅ Configuración aplicada en $BASHRC_PATH"
source "$BASHRC_PATH"
