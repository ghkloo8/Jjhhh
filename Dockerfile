FROM ubuntu:22.04

# Render impose un port unique (fourni par $PORT)
ENV PORT=10000
ENV DISPLAY=:1
ENV RESOLUTION=1920x1080

RUN apt-get update && apt-get install -y \
    tigervnc-standalone-server \
    tigervnc-common \
    novnc \
    websockify \
    xvfb \
    openbox \
    firefox \
    dbus-x11 \
    xterm \
    && apt-get clean

RUN echo "#!/bin/bash

mkdir -p /root/.vnc
echo -n '' > /root/.vnc/passwd
chmod 600 /root/.vnc/passwd

# Lancer Xvnc
Xvnc :1 -geometry \$RESOLUTION -depth 24 -rfbport 5901 -SecurityTypes=None &

sleep 2

# Lancer Openbox et Firefox
openbox &
firefox &

# Render impose d'écouter sur \$PORT
websockify --web=/usr/share/novnc/ \$PORT localhost:5901

" > /start.sh && chmod +x /start.sh

CMD ["/start.sh"]
