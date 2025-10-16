#!/bin/bash
set -e

echo "🚀 Atualizando pacotes..."
sudo apt update -y
sudo apt install -y ca-certificates curl gnupg lsb-release

echo "📦 Adicionando repositório oficial do Docker..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "🧩 Adicionando o repositório ao apt..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "🐳 Instalando Docker e Docker Compose..."
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

echo "✅ Docker instalado com sucesso!"
sudo usermod -aG docker vagrant
