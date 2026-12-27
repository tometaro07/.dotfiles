echo "Preparing to install Fedora from a minimal install"

echo "Installing Fedora groups"
sudo dnf group install admin-tools base-graphical dial-up fonts hardware-support multimedia networkmanager-submodules printing standard development-tools -y

echo "Installing Hyprland Packages"
sudo dnf copr enable lionheartp/Hyprland -y

sudo dnf install hyprland hyprpaper hypridle hyprlock hyprpolkitagent hyprland-guiutils grim slurp wlsunset xdg-desktop-portal-wlr xorg-x11-server-Xwayland hyprsunset wl-clipboard socat noctalia noctalia-greeter -y

sudo dnf install pip python-devel portaudio-devel libsndfile-devel gtk3-devel gcc-c++ -y
pip install uv

echo "Installing Essencials" 
sudo dnf install nautilus blueman nmtui bolt fprintd-pam gnome-keyring-pam gvfs gvfs-smb imv kanshi lxqt-policykit mpv pavucontrol pinentry-gnome3 playerctl pulseaudio-utils system-config-printer wev xarchiver xdg-desktop-portal-gtk glib2-devel openvpn pciutils -y

echo "Install Ghostty and Starship"
# sudo dnf copr enable scottames/ghostty -y
sudo dnf copr enable atim/starship -y
# sudo dnf install ghostty
sudo dnf install starship stow wget qalc fzf -y

sudo dnf remove nwg-panel wofi btop -y
sudo dnf install wlr-randr -y

echo "Install Tools"
sudo dnf install https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y

sudo dnf install vlc flatpak cabextract htop -y
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# Writing related
sudo dnf install neovim zathura-pdf-mupdf xorg-x11-font-utils libreoffice-impress libreoffice-calc libreoffice-writer okular -y
sudo dnf install texlive-scheme-full --setopt=install_weak_deps=False
sudo rpm -i https://downloads.sourceforge.net/project/mscorefonts2/rpms/msttcore-fonts-installer-2.6-1.noarch.rpm -y

# Photo and Image related
sudo dnf install shotwell gimp rawtherapee inkscape -y

# Gaming and socials
echo "Install Gaming"
sudo dnf install steam lutris dkms joystick antimicrox -y

sudo git clone https://github.com/paroj/xpad.git /usr/src/xpad-0.4
sudo dkms install -m xpad -v 0.4

echo "Install Others"
sudo dnf install thunderbird discord -y

flatpak install flathub app.zen_browser.zen com.spotify.Client app.grayjay.Grayjay -y

wget -c https://proton.me/download/PassDesktop/linux/x64/ProtonPass.rpm
sudo dnf install ./ProtonPass.rpm
rm ProtonPass.rpm

# Setup configs
echo "Setup config files"
stow hyprland/
stow terminal/
stow tools/

# Icons and fonts
git clone https://github.com/bikass/kora.git /tmp/kora
sudo cp -r /tmp/kora/kora* /usr/share/icons/
sudo gtk-update-icon-cache /usr/share/icons/kora
gsettings set org.gnome.desktop.interface icon-theme 'kora'

sudo dnf install adw-gtk3-theme -y
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'  # or 'prefer-light'

sudo mkdir -p /usr/share/fonts/JetBrainsMonoNerd
curl -fLo /tmp/JetBrainsMono.tar.xz https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
sudo tar -xf /tmp/JetBrainsMono.tar.xz -C /usr/share/fonts/JetBrainsMonoNerd --no-same-owner
sudo fc-cache -f
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font Propo Regular 11'

# Setup greeter
echo "Setup Noctalia-greeter"
sudo mv /etc/greetd/config.toml /etc/greetd/config.toml.backup
sudo touch /etc/greetd/config.toml

echo "[terminal]" | sudo tee -a /etc/greetd/config.toml
echo "vt = 1" | sudo tee -a /etc/greetd/config.toml
echo "" | sudo tee -a /etc/greetd/config.toml
echo "[default_session]" | sudo tee -a /etc/greetd/config.toml
echo 'command = "/usr/bin/noctalia-greeter-session"' | sudo tee -a /etc/greetd/config.toml
echo 'user = "tometaro"' | sudo tee -a /etc/greetd/config.toml

systemctl --user enable hyprpolkitagent

sudo touch /etc/tmpfiles.d/noctalia-greeter.conf
echo 'd /var/lib/noctalia-greeter 0750 tometaro tometaro -' | sudo tee -a /etc/tmpfiles.d/noctalia-greeter.conf

sudo systemd-tmpfiles --create noctalia-greeter.conf
sudo noctalia-greeter-apply-appearance --setup-system
sudo env noctalia-greeter-apply-appearance --setup-system
sudo systemctl enable greetd

sudo cp ./greetd/greeter.toml /var/lib/noctalia-greeter/greeter.toml

sudo systemctl set-default graphical.target


# Setup .bashrc
echo "Setup .bashrc"
echo "" >> ~/.bashrc
echo "# Starship" >> ~/.bashrc
echo 'eval "$(starship init bash)"' >> ~/.bashrc

echo "" >> ~/.bashrc
echo "# Vim" >> ~/.bashrc
echo "alias vim='nvim'" >> ~/.bashrc

echo "" >> ~/.bashrc
echo "# Set up fzf key bindings and fuzzy completion" >> ~/.bashrc 
echo 'eval "$(fzf --bash)"' >> ~/.bashrc
echo "export FZF_COMPLETION_PATH_OPTS='--walker file,dir,follow,hidden'" >> ~/.bashrc
echo "export FZF_COMPLETION_DIR_OPTS='--walker dir,follow,hidden'" >> ~/.bashrc


# Install NVidia drivers

echo "Install Nvidia Drivers"
if [[ $(lspci -k | grep -EA3 'VGA|3D|Display' | grep 'NVIDIA') ]]; then

    sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

    sudo dnf update -y # and reboot if you are not on the latest kernel
    sudo dnf install akmod-nvidia # rhel/centos users can use kmod-nvidia instead
    sudo dnf install xorg-x11-drv-nvidia-cuda #optional for cuda/nvdec/nvenc support

    sudo dnf install xorg-x11-drv-nvidia-power
    sudo systemctl enable nvidia-{suspend,resume,hibernate}
# Optional: tweak "nvidia options NVreg_TemporaryFilePath=/var/tmp" from /etc/modprobe.d/nvidia.conf as needed if you have issue with /tmp as tmpfs with nvidia suspend )

    sudo dnf install nvidia-vaapi-driver libva-utils vdpauinfo

    sudo dracut -f
fi

sudo reboot
