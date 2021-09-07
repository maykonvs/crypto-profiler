#!/bin/bash

WORKSPACE_FOLDER='/workspaces/crypto-profiler'
BUILD_FOLDER=$WORKSPACE_FOLDER/build/arm
IMGS_FOLDER=$WORKSPACE_FOLDER/sim/imgs
DISKS_FOLDER=$IMGS_FOLDER/full_system/disks

cd $DISKS_FOLDER

MNT_DIR='disk_mnt'
mkdir -p disk_mnt

# Montando o sistema de arquivos da imagem
mount -o loop,offset=32256 aarch32-ubuntu-natty-headless-mjw.img $MNT_DIR

# Copiando os executáveis compilados para ARM para uma pasta dentro da imagem
TARGET_DIR=$MNT_DIR/home/gem5/crypto-profiler
mkdir -p $TARGET_DIR
cp $BUILD_FOLDER/*.out $TARGET_DIR

# Desmontando o sistema de arquivos e removendo a pasta temporária
umount $MNT_DIR
rmdir $MNT_DIR
