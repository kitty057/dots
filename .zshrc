# miscellaneous
fastfetch --color magenta --logo-color-1 magenta
export EDITOR=nvim
export VISUAL=nvim
HISTFILE=~/history
HISTSIZE=32768
SAVEHIST=32768
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
export GDK_SCALE=2
export SHELL=zsh
export RANDOMNUMBER=0
export JAVA_HOME=/usr/lib/jvm/java-25s-openjdk
PROMPT='%B%F{#531eb7}[%n@%M %1~]%f%b '
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias sthr="dbus-run-session start-hyprland"
eval "$(dircolors -b)"
export XDG_CURRENT_DESKTOP=hyprland
export XDG_SESSION_DESKTOP=hyprland

# binds
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# path
export PATH="$PATH:$(find ~/.local/bin -mindepth 1 -maxdepth 1 -type d|tr '\n' ':')"

# functions *starts sweating profusely*
dfwp() {
    hyprctl hyprpaper wallpaper "DP-5,/home/zero/walls/switch/wall2.png"
}
astolfowallpaper() { # i like girls, i swear!
    hyprctl hyprpaper wallpaper "DP-5,/home/zero/walls/astolfo01.png"
}
editpowinternal() {
    chown root:root /pow
    chattr -i /pow
    chmod +r /pow
    nvim /pow
    chmod -r /pow
    chattr +i /pow
}

editpow() {
    doas -u root sh -c 'chown root:root /pow && chattr -i /pow && chmod +r /pow && nvim /pow && chmod -r /pow && chattr +i /pow'
}

md() {
    mullvad disconnect
}
mc() {
    mullvad connect
}
confb() {
   rsync -avh ~/.config/ kitty@192.168.0.135:/home/kitty/k2b_config_backup
}
encdir() {
    tar -cf "$1" "$2"
    7z a -p -mhe=on "$1".7z "$1"
}
dcrdir() {
    7z x "$1"
}
mdl() {
    yt-dlp --extractor-args "youtube:player_js_variant=tv" --no-playlist --embed-metadata --embed-thumbnail --extract-audio --cookies-from-browser "$1" --audio-format "$2" "$3" -o "$4"
}
ydl() {
    yt-dlp --no-playlist --embed-metadata --embed-thumbnail --cookies-from-browser "$1" "$2" -o "$3"
}
birth() {
    stat /|grep -i birth|sed 's/ Birth: //g'
}
redns() {
    sudo chattr -i /etc/resolv.conf
    sleep 0.1
    echo 'nameserver 192.168.0.135'|sudo tee /etc/resolv.conf
    sleep 0.1
    sudo chattr +i /etc/resolv.conf
}
compromisefileWARNING() { # this one's bad.
    sudo chattr -i /file && sudo chmod +r /file
}
editfile() {
    sudo chattr -i /file && sudo chmod +r /file
    sudo XDG_CONFIG_HOME=/home/k2b/.config XDG_DATA_HOME=/home/k2b/.local/share nvim /file
    sudo chmod -r /file && sudo chattr +i /file
}
securefile() {
    sudo chmod -r /file && sudo chattr +i /file
}
wea() {
    # bluetoothctl connect 88:08:94:86:09:C8 # this was for when i used bluetooth, i don't anymore, especially since i got the dt770s.
    wpctl set-default $(wpctl status|grep -i "unitek y-247a"|grep -i "analog stereo"|grep -vi 'bluez'|awk -F'.' '{print $1}'|tr -d '* │')
}
wes() {
    wpctl set-default $(wpctl status|grep -i "ga106 high definition"|grep -i "digital stereo"|awk -F'.' '{print $1}'|tr -d '* │')
}
jellyfind() {
   jellyfin --webdir=/home/k2b/.local/bin/jellyfin-web/dist --ffmpeg /usr/lib/jellyfin-ffmpeg/ffmpeg
}
lgssh() {
    ssh -p 9922 -i ~/.ssh/webostv_webos -oHostKeyAlgorithms=+ssh-rsa -oPubkeyAcceptedKeyTypes=+ssh-rsa prisoner@192.168.0.189
}
cfunc() {
    gcc -Wall -Wextra -static -o ~/ccf ~/proj/ccf/func.c
    sudo cp ~/ccf /usr/lib/ccf
}
repo() {
    rc-service --user pipewire restart
    rc-service --user pipewire-pulse restart
    killall -e xdg-desktop-portal-hyprland
    killall xdg-desktop-portal
    /usr/lib/xdg-desktop-portal-hyprland & disown
    sleep 2
    /usr/lib/xdg-desktop-portal & disown
    rc-service --user pipewire restart
    rc-service --user pipewire-pulse restart
}
yyztir() {
    cp ~/ritzyy/ritzy0.jpg ~/
    firefox ~/ritzy0.jpg
    sleep 0.1
    rm ~/ritzy0.jpg
}
ndnsnm() {
    nmcli device disconnect wlan0
    sleep 1
    nmcli connection down 'Wired connection 1'
    nmcli device down 'eth0'
    nmcli device up 'eth0'
    nmcli connection up 'Wired connection 1'
    sleep 1
    nmcli device disconnect wlan0
}
ndns() {
    nmcli device disconnect wlan0
    sleep 1
    nmcli connection down 'Wired connection 1'
    nmcli device down 'eth0'
    nmcli device up 'eth0'
    nmcli connection up 'Wired connection 1'
    sleep 1
    nmcli device disconnect wlan0
    mullvad connect
}
nmready() {
    set -e
    nmcli device disconnect wlan0
    sudo chattr -i /etc/resolv.conf
    echo 'nameserver 192.168.0.135'|sudo tee /etc/resolv.conf
    sudo chattr +i /etc/resolv.conf
    nmcli connection down 'Wired connection 1'
    nmcli device down 'eth0'
    nmcli device up 'eth0'
    nmcli connection up 'Wired connection 1'
    sleep 0.5
    nmcli device disconnect wlan0
}
dns() {
    echo 'nameserver 192.168.0.135'|sudo tee /etc/resolv.conf
    mullvad connect 
}
ready() {
    sudo chattr -i /etc/resolv.conf
    echo 'nameserver 192.168.0.135'|sudo tee /etc/resolv.conf
    sudo chattr +i /etc/resolv.conf
    nmcli connection down 'Wired connection 1'
    nmcli device down 'eth0'
    nmcli device up 'eth0'
    nmcli connection up 'Wired connection 1'
    sleep 1
    nmcli device disconnect wlan0
    sleep 1
    mullvad connect
}
fixterr() {
    sudo chattr -i /etc/resolv.conf
    mullvad disconnect
    nmcli connection down "Wired connection 1"
    nmcli connection up "Wired connection 1"
}
bat4() {
    rsync -avh ~/documentations kitty@192.168.0.135:/home/kitty/
    rsync -avh ~/proj kitty@192.168.0.135:/home/kitty/
}
shutdown() {
    sudo openrc-shutdown -p now
}
locai() {
    ./Downloads/koboldcpp-linux-x64
}
arct4() {
    rsync -avh "/mnt/sdd2/SteamLibrary/steamapps/common/ARK/ShooterGame/Saved/Config/WindowsNoEditor/" kitty@192.168.0.135:/home/kitty/ark-windowsnoeditor.bak
}
docut4() {
    rsync -avh ~/documentations kitty@192.168.0.135:/home/kitty/
    rsync -avh ~/proj kitty@192.168.0.135:/home/kitty/
}
t4() {
    ssh kitty@192.168.0.135
}
dora() {
    ssh dora@192.168.0.157
}
rspk() {
    pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo
}
hbat() {
    upower -i /org/freedesktop/UPower/devices/headset_dev_88_08_94_86_09_C8
}
dsbat() {
    upower -i $(upower -e|grep -iE "ps|sony|dualshock|ds|playstation")
}
spkr() {
    pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo
    rewaybar
}
sound() {
    eq
    pactl set-default-sink bluez_sink.88_08_94_86_09_C8.a2dp_sink
    # wpctl set-default 
    rewaybar
}
vterraria() {
    ~/games/terraria/Terraria.bin.x86_64 -nosteam & pid=$!; disown "$pid"; sleep 1.5; kitty @ close-window
}
terraria() {
    ~/games/tModLoader/start-tModLoader.sh -nosteam & pid=$!; disown "$pid"; sleep 1.5; kitty @ close-window
}
clr() {
    bluetoothctl connect AC:36:1B:E1:34:E6
}
baknier() {
    sudo chattr -R -i ~/NieR-save/
    sudo cp -r /home/k2b/.local/share/Steam/steamapps/compatdata/524220/pfx/drive_c/users/steamuser/Documents/My\ Games/NieR_Automata /home/k2b/NieR-save
    sudo cp -r /home/k2b/.local/share/Steam/steamapps/compatdata/524220/pfx/drive_c/users/steamuser/Documents/My\ Games/NieR_Automata /home/k2b/NieR-save/NieR_Automata-single
    rsync -avh ~/NieR-save/ kitty@192.168.0.135:/home/kitty/
    sudo chattr -R +i ~/NieR-save/
}
eq() {
    bluetoothctl connect 88:08:94:86:09:C8
}
:q() {
    exit
}
rewaybar() {
    pkill -9 -x waybar
    waybar & disown
}
qw() {
    codium ~/.config/hypr/hyprland.lua
}
qwq() {
    codium ~/.bashrc
}
ase() {
    bluetoothctl power on
    bluetoothctl agent on
    bluetoothctl connect 88:08:94:86:09:C8
    pactl set-default-sink bluez_sink.88_08_94_86_09_C8.a2dp_sink
}
tfs() {
    sudo mount /dev/sdd1 /mnt/sdd2 
}
source ~/.zsh-autopair/autopair.zsh
autopair-init
bindkey '^H' backward-kill-word
