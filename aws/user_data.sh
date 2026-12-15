
#!/bin/bash

# Update package lists and install prerequisites
apt-get update -y
apt-get install -y ca-certificates curl

# Create directory for Docker's GPG key
install -m 0755 -d /etc/apt/keyrings

# Download Docker's official GPG key
curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc

chmod a+r /etc/apt/keyrings/docker.asc

# Add Docker's official APT repository
cat > /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# Update package lists
apt-get update -y

# Install Docker Engine and plugins
apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

# Enable Docker to start automatically on boot
systemctl enable docker

# Start Docker
systemctl start docker

# Verify Docker installation
docker --version
docker compose version

echo "Docker installation completed successfully"
