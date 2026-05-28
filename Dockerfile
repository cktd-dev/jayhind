# Kali Linux official base image
FROM kalilinux/kali-rolling

# System update aur GUI + NoVNC tools install karna
RUN apt-get update && apt-get install -y \
    kali-desktop-xfce \
    tigervnc-standalone-server \
    novnc \
    websockify \
    curl \
    git \
    && apt-get clean

# Environment variable set karein (Password security ke liye)
ENV USER=root
ENV PASSWORD=kali

# VNC setup folder aur default password configuration
RUN mkdir -p /root/.vnc && \
    echo $PASSWORD | vncpasswd -f > /root/.vnc/passwd && \
    chmod 600 /root/.vnc/passwd

# SnapDeploy ke liye port expose karein
EXPOSE 6080

# NoVNC start karne ke liye startup script
CMD vncserver :1 -geometry 1280x720 -depth 24 && \
    websockify --web=/usr/share/novnc/ 6080 localhost:5901
