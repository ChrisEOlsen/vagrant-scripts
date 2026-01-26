#!/bin/bash
# 1. Update and install C toolchain + Clipboard support
sudo apt-get update
sudo apt-get install -y build-essential cmake clangd git curl valgrind gdb strace htop tmux xclip

# 2. Install Neovim
curl -LO https://github.com/neovim/neovim/releases/download/stable/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

# 3. Force remove the directory regardless of contents or mount status
sudo rm -rf /home/vagrant/.config/nvim

# 4. Clone the repo using HTTPS
git clone https://github.com/ChrisEOlsen/nvim.git /home/vagrant/.config/nvim

# 5. Fix permissions
sudo chown -R vagrant:vagrant /home/vagrant/.config/nvim

# 6. Configure Tmux for Clipboard and Vim support
cat <<EOF > /home/vagrant/.tmux.conf
set -s set-clipboard on
setw -g mode-keys vi
set -g default-terminal "screen-256color"
EOF

# 7. Finalize permissions for home directory
sudo chown -R vagrant:vagrant /home/vagrant/

# 8. Speed up SSH (Disable DNS lookups to stop input lag)
sudo sed -i 's/#UseDNS yes/UseDNS no/' /etc/ssh/sshd_config
sudo systemctl restart ssh

# 9. Install Lazygit
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
sudo install lazygit /usr/local/bin
rm lazygit.tar.gz lazygit
