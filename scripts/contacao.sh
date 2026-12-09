#!/bin/bash

grep -oE '[[:alpha:]]+' dados/treino.txt |
gawk '{print tolower($0)}' |
sort -u > dados/palavras.txt


gawk '{
    original=$0
    abrev=original
    gsub(/[aeiouáàâãéêíóôõúAEIOUÁÀÂÃÉÊÍÓÔÕÚ]/,"",abrev)
    if (abrev != "" && abrev != original)
        print abrev "\t" original
}' dados/palavras.txt > resultados/abreviaturas_contracao.txt

