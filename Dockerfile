FROM ubuntu:noble

LABEL maintainer="Kazam <kazam0180@discord>"

RUN dpkg --add-architecture i386 \
    && apt update && apt upgrade -y \
    && apt install -y curl ca-certificates libspeex1:i386 libmysqlclient21:i386 ffmpeg libstdc++5:i386 unzip \
    && adduser --disabled-password --home /home/container container

COPY ./serverfiles.sh /serverfiles.sh
RUN chmod +x /serverfiles.sh && /serverfiles.sh

COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

CMD ["/bin/bash", "/entrypoint.sh"]
