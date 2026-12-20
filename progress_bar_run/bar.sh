#!/bin/bash

# Barra de progresso verde com caracteres ajustáveis
progress_bar_run() {
    local bar=$1
    local barlength=${#bar}
    local i=0 n

    while (( i < 100 )); do
        n=$(( i * barlength / 100 ))
        printf '\e[00;32m\r[%-*s]\e[00m' "$barlength" "${bar:0:n}"
        (( i += RANDOM % 5 + 2 ))
        sleep 0.02
    done
}

spinlong() {
    progress_bar_run " +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++ "
}

spinlong2() {
    progress_bar_run " 01100111001001001110111001101010101010110101001010111001010101010101010"
}

spinlong
printf '\n'
spinlong2
printf '\n'
