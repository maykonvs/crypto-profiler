#!/bin/bash

RUNSCRIPTS_FOLDER='/workspaces/crypto-profiler/sim/gem5/gem5-auto/runscripts'

cd $RUNSCRIPTS_FOLDER
SCRIPTS=$(find . -name "*-test.sh")

for script in ${SCRIPTS}; 
do
    echo Rodando $script
    bash $script
done 