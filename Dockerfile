FROM ubuntu:latest

SHELL ["/bin/bash", "-c"]

RUN rm /etc/apt/sources.list \
    && echo -e "deb http://repo.iut.ac.ir/ubuntu/ noble main restricted universe multiverse\n\
deb http://repo.iut.ac.ir/ubuntu/ noble-updates main restricted universe multiverse\n\
deb http://repo.iut.ac.ir/ubuntu/ noble-security main restricted universe multiverse"\
    > /etc/apt/sources.list.d/my.list \
    && echo -e "Types: deb\n\
URIs: http://ir.archive.ubuntu.com/ubuntu/\n\
Suites: noble noble-updates noble-backports\n\
Components: main restricted universe multiverse\n\
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg"\
    > /etc/apt/sources.list.d/me.sources \
    && apt-get update

RUN rm -rf /etc/apt/sources.list.d/ubuntu.sources
