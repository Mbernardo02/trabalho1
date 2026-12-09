#!/bin/bash

gawk '{
    palavra = $0
    for (i = 1; i <= length(palavra); i++) {
        prefixo = substr(palavra, 1, i)
        contagem[prefixo]++
    }
    palavras[NR] = palavra
}
END {
    for (n = 1; n <= NR; n++) {
        palavra = palavras[n]
        for (i = 1; i < length(palavra); i++) {
            prefixo = substr(palavra, 1, i)
            if (contagem[prefixo] == 1) {
                print prefixo "\t" palavra
                break
            }
        }
    }
}' dados/palavras.txt > resultados/abreviaturas_truncagem.txt
