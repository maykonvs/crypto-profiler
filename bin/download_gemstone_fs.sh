#!/bin/bash

WORKSPACE_FOLDER='/workspaces/crypto-profiler'
IMGS_FOLDER=$WORKSPACE_FOLDER/sim/imgs

rm -rf $IMGS_FOLDER
mkdir -p $IMGS_FOLDER
cd $IMGS_FOLDER

echo
echo
echo "Iniciando download das imagens de sistema..."
echo "Isto pode demorar um bom tempo (em torno de 2h)!"
echo
echo

wget http://gemstone.ecs.soton.ac.uk/downloads/gem5-full-system-files/full_system-2017-12-04.tar.gz

echo
echo
echo "Descompactando..."
echo
echo

tar zxvf full_system-2017-12-04.tar.gz

echo
echo
echo "Removendo arquivo tar para economizar espaço..."

rm full_system-2017-12-04.tar.gz

echo
echo
echo "Pronto!"
