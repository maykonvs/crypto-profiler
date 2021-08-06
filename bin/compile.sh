#!/bin/bash

HASHS=('sha256_wolfssl' 'sha512_wolfssl' 'sha3_256_wolfssl' 'sha3_512_wolfssl')
SIGNS=('rsa_wolfssl' 'ecc_secp256k1_wolfssl')

COMPILER='gcc'

COMPILER_FLAGS=''

LINKER_DEFINES='-DPRINT'
#LINKER_DEFINES=''
HASH_LINKER_DEFINES=''
SIGN_LINKER_DEFINES='-DSIGN_DATA'

LINKER_FLAGS='-lwolfssl'
HASH_LINKER_FLAGS=''
SIGN_LINKER_FLAGS='-lm -lpthread'

SRC_FOLDER='src'
OUTPUT_FOLDER='build'

cd /workspaces/crypto-profiler

rm -rf $OUTPUT_FOLDER
mkdir $OUTPUT_FOLDER

# Compilando os testes somente com hash (sem assinatura)
for I in ${HASHS[*]}; 
do 
    $COMPILER $COMPILER_FLAGS $SRC_FOLDER/test_sender.c $SRC_FOLDER/protobuf/data_protobuf.c $SRC_FOLDER/wolfssl/hash_${I}.c $SRC_FOLDER/send_mock.c $SRC_FOLDER/print.c $LINKER_DEFINES $HASH_LINKER_DEFINES $LINKER_FLAGS $HASH_LINKER_FLAGS -o $OUTPUT_FOLDER/test_sender_${I}.out
    $COMPILER $COMPILER_FLAGS $SRC_FOLDER/test_receiver.c $SRC_FOLDER/protobuf/receive_protobuf.c $SRC_FOLDER/wolfssl/receive_${I}.c $SRC_FOLDER/wolfssl/hash_${I}.c $SRC_FOLDER/protobuf/data_protobuf.c $SRC_FOLDER/print.c $LINKER_DEFINES $HASH_LINKER_DEFINES $LINKER_FLAGS $HASH_LINKER_FLAGS -o $OUTPUT_FOLDER/test_receiver_${I}.out
done;

# Compilando os testes com hash e assinatura
for I in ${HASHS[*]}; 
do 
    for J in ${SIGNS[*]}; 
    do 
        $COMPILER $COMPILER_FLAGS $SRC_FOLDER/test_sender.c $SRC_FOLDER/protobuf/data_protobuf.c $SRC_FOLDER/wolfssl/hash_${I}.c $SRC_FOLDER/wolfssl/sign_${J}.c $SRC_FOLDER/send_mock.c $SRC_FOLDER/print.c $LINKER_DEFINES $SIGN_LINKER_DEFINES $LINKER_FLAGS $SIGN_LINKER_FLAGS -o $OUTPUT_FOLDER/test_sender_${I}_${J}.out
        $COMPILER $COMPILER_FLAGS $SRC_FOLDER/test_receiver.c $SRC_FOLDER/protobuf/receive_protobuf.c $SRC_FOLDER/wolfssl/receive_${I}_${J}.c $SRC_FOLDER/wolfssl/hash_${I}.c $SRC_FOLDER/wolfssl/sign_${J}.c $SRC_FOLDER/protobuf/data_protobuf.c $SRC_FOLDER/print.c $LINKER_DEFINES $SIGN_LINKER_DEFINES $LINKER_FLAGS $SIGN_LINKER_FLAGS -o $OUTPUT_FOLDER/test_receiver_${I}_${J}.out
    done;
done;
