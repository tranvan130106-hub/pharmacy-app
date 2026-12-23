FROM dorowu/ubuntu-desktop-lxde-vnc
RUN apt-get update && apt-get install -y openjdk-11-jre
COPY app.jar /app/app.jar
RUN mkdir -p /root/.config/autostart && \
    printf "[Desktop Entry]\nType=Application\nExec=java -jar /app/app.jar\n" > /root/.config/autostart/app.desktop
