#!/bin/bash

# Cifra de César: lê stdin e desloca as letras em $1 posições
caesar() {
    local n=$(( ($1 % 26 + 26) % 26 ))
    local up=ABCDEFGHIJKLMNOPQRSTUVWXYZ
    local lo=abcdefghijklmnopqrstuvwxyz
    tr "$up$lo" "${up:n}${up:0:n}${lo:n}${lo:0:n}"
}

# ROT13 é a cifra de César com deslocamento 13 (ela é a própria inversa)
rot13() {
    caesar 13
}

# Exemplos
echo "THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG" | caesar 3    # QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD
echo "QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD" | caesar -3   # THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG
echo "THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG" | rot13      # GUR DHVPX OEBJA SBK WHZCF BIRE GUR YNML QBT
echo "GUR DHVPX OEBJA SBK WHZCF BIRE GUR YNML QBT" | rot13      # THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG
