# LibreOffice Headless with UNO API in Docker

[![Docker Pulls](https://img.shields.io/docker/pulls/hdejager/libreoffice-api?logo=docker)](https://hub.docker.com/r/hdejager/libreoffice-api)

An image that runs [LibreOffice](https://www.libreoffice.org) in headless mode and exposes its [UNO API](https://api.libreoffice.org) on port 8100. [unoserver](https://github.com/unoconv/unoserver) manages the LibreOffice process and also provides its `unoconvert` client inside the container.

Java libraries such as [JODConverter](https://github.com/jodconverter/jodconverter) can connect to the UNO socket on port 8100. The unoserver conversion service listens only inside the container on port 2003; it is separate from the UNO socket.

## Build and run

```sh
docker build -t libreoffice-api .
docker network create libreoffice-net
docker run -d --name libreoffice --network libreoffice-net -p 127.0.0.1:8100:8100 libreoffice-api
```

Use a private container network instead of publishing port 8100 when the client runs in another container. Neither the UNO socket nor unoserver has authentication, so do not expose them to untrusted networks.

## Connect from a Java application

The maintained [JODConverter](https://github.com/jodconverter/jodconverter) can use its [AttachedOfficeManager](https://jodconverter.github.io/jodconverter/latest/configuration/attached-manager/) to connect to this image's UNO socket. Install JODConverter in the Java application, where its conversion code runs. For a Spring Boot application on the same Docker network, configure its [starter](https://jodconverter.github.io/jodconverter/latest/getting-started/modules/) like this:

```yaml
jodconverter:
  attached:
    enabled: true
    host-name: libreoffice
    port-numbers: 8100
    load-document-mode: remote
```

Attach the Java application container to `libreoffice-net`; `libreoffice` is then the server's network name. If the Java application runs on the Docker host using the published port above, use `127.0.0.1` instead. The `remote` document mode streams files between containers that do not share a filesystem.

## Convert a file inside the container

For example, convert an HTML file to PDF:

```sh
docker cp test.html libreoffice:/tmp/test.html
docker exec libreoffice /opt/unoserver/bin/unoconvert /tmp/test.html /tmp/test.pdf
docker cp libreoffice:/tmp/test.pdf .
```

`unoconvert` uses unoserver's local conversion service. Existing UNO clients should continue to use port 8100.

## Publishing

Every push to `master` builds and publishes `linux/amd64` and `linux/arm64` images to [Docker Hub](https://hub.docker.com/r/hdejager/libreoffice-api) as `latest` and `sha-<commit>`. This includes merges to `master`. The workflow can also be started manually from GitHub Actions.

Configure the repository Actions secret `DOCKERHUB_TOKEN` with a Docker Hub personal access token for the `hdejager` account that can push to this repository. The workflow uses that token only to log in to Docker Hub.
