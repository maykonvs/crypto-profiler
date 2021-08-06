FROM ubuntu:18.04

# TODO: Instalar o pacote python-pip e o scons utilizando o pip install scons==2.5.1
# TODO: Adicionar a pasta /usr/local/lib/python2.7/dist-packages no PATH
# TODO: Criar a variável de ambiente export SCONS_LIB_DIR=/usr/local/lib/python2.7/dist-packages/scons-2.5.1
# TODO: Instalar o g++-6 e gcc-6, e compilar o gem5 com o comando "CC=gcc-6 CXX=g++-6 scons build/ARM/gem5.opt -j 8"
# TODO: Instalar telnet
RUN apt -y update
RUN apt -y upgrade
RUN apt -y install git scons swig gcc m4 python python-dev libgoogle-perftools-dev g++ zlib1g-dev
RUN apt -y install gcc-arm-linux-gnueabihf autoconf libtool wget make
RUN apt -y clean

# Instalando o wolfssl.
WORKDIR /usr/local/src
RUN git clone https://github.com/wolfssl/wolfssl.git
WORKDIR /usr/local/src/wolfssl
RUN ./autogen.sh
RUN ./configure --enable-sha3 --enable-sha512 --enable-ecc --enable-ecccustcurves --enable-eccencrypt CFLAGS="-DHAVE_ECC_KOBLITZ"
RUN make
RUN make install
RUN ldconfig

ENTRYPOINT bash
