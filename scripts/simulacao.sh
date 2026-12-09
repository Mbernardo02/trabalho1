#!/bin/bash

total=$(wc -m < dados/teste.txt)

for metodo in contracao truncagem metodo3
do
    echo "Metodo: $metodo"

    gawk -F '\t' -v total="$total" '
    NR==FNR {
        cont[$1]++
        abreviatura[$2]=$1
        next
    }
    {
        texto=$0
        while (match(texto, /[[:alpha:]]+/)) {
            palavra=substr(texto,RSTART,RLENGTH)
            abrev=abreviatura[palavra]

            if (abrev != "" && cont[abrev]==1 && length(abrev)<length(palavra)) {
                poupanca+=length(palavra)-length(abrev)
                substituidas++
            }

            texto=substr(texto,RSTART+RLENGTH)
        }
    }
    END {
        print "Palavras substituidas:", substituidas+0
        print "Caracteres originais:", total
        print "Caracteres apos substituicao:", total-poupanca
        print "Caracteres poupados:", poupanca+0
        printf "Poupanca: %.2f%%\n\n", poupanca/total*100
    }' "resultados/abreviaturas_${metodo}.txt" dados/teste.txt

done > resultados/simulacao.txt
