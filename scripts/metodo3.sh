#!/bin/bash

gawk '{
    palavra = $0
    n = length(palavra)

    if (n > 2) {
        inicio = substr(palavra, 1, 1)
        meio = substr(palavra, 2, n-2)
        fim = substr(palavra, n, 1)

        gsub(/[aeiouáàâãéêíóôõúAEIOUÁÀÂÃÉÊÍÓÔÕÚ]/, "", meio)

        abrev = inicio meio fim

        if (length(abrev) < n)
            print abrev "\t" palavra
    }
}' dados/palavras.txt > resultados/abreviaturas_metodo3.txt
