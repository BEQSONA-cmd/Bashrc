# Quick edit and reload zsh configuration
alias vz="vim ~/.zshrc; source ~/.zshrc"

# SSH connection to server using private key
alias myserver="ssh -i ~/.ssh/private.key ubuntu@{ip}"

# Start QEMU virtual machine with accelerated graphics
alias vm="/usr/bin/qemu-system-x86_64 \
    -monitor stdio \
    -machine accel=kvm \
    -m 4096 \
    -cpu host,+aes,+ssse3 \
    -smp 8 \
    -drive file=/goinfre/$USER/ubuntu.img,if=virtio,cache=none,aio=threads \
    -boot once=c,menu=off \
    -netdev user,id=vmnic,hostfwd=tcp::25565-:25565 \
    -device virtio-net-pci,netdev=vmnic \
    -rtc base=localtime \
    -name Ubuntu \
    -vga virtio \
    -display gtk,gl=on,grab-on-hover=on,full-screen=on,show-cursor=on"
    
# Install Ubuntu from ISO to QEMU virtual machine
alias vmi=" \
    IMG_FILE=/goinfre/$USER/ubuntu.img; \
    ISO_FILE=/goinfre/$USER/ubuntu.iso; \
    if [ ! -f \$IMG_FILE ]; then \
        qemu-img create -f qcow2 \$IMG_FILE 30G; \
    fi; \
    /usr/bin/qemu-system-x86_64 \
    -boot d \
    -machine accel=kvm \
    -cdrom \$ISO_FILE \
    -m 4096 \
    -cpu host \
    -smp 8 \
    -net nic \
    -net user \
    -drive file=\$IMG_FILE,format=qcow2 \
    -vga virtio \
    -display gtk,gl=on,grab-on-hover=on,full-screen=on,show-cursor=on"

# Load test website with siege (255 concurrent users)
alias ts="siege -c255 -t100 -r22 http://localhost:3000"

# Fast parallel make with 12 threads
alias mr="make -j12 re"

# Java development environment setup
export JAVA_HOME="$HOME/.local/jdk-23"
export PATH="$JAVA_HOME/bin:$PATH"

# Install Python packages with system override
alias pi="pip3 install --break-system-packages"

# Add ffmpeg to PATH for media processing
export PATH="$PATH:/home/btvildia/goinfre/ffmpeg"

# Node Version Manager setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Use specific Node.js version
nvm use 22.13.1

# Expose local server to internet via ngrok
alias ngrok="~/ngrok http 8080"
