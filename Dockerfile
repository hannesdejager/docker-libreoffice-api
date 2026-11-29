FROM debian:trixie-slim
LABEL maintainer="Hannes de Jager <hannes.de.jager@gmail.com>"

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    openjdk-21-jre-headless \
    libreoffice-nogui libreoffice-java-common python3-venv \
    hyphen-af hyphen-en-us \
    fonts-dejavu fonts-dejavu-core fonts-dejavu-extra \
    fonts-droid-fallback fonts-dustin fonts-f500 fonts-fanwood fonts-freefont-ttf fonts-liberation \
    fonts-lmodern fonts-lyx fonts-sil-gentium fonts-texgyre fonts-tlwg-purisa fonts-opensymbol \
    && python3 -m venv --system-site-packages /opt/unoserver \
    && /opt/unoserver/bin/pip install --no-cache-dir unoserver==3.7 \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 8100

CMD ["/opt/unoserver/bin/unoserver", "--uno-interface", "0.0.0.0", "--uno-port", "8100"]
