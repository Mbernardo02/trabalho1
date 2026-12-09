#!/bin/bash

total=$(wc --lines < dados/frasesPublico10000.txt)
treino=$((total * 80/100))
teste=$((total - treino))

head -n "$treino" dados/frasesPublico10000.txt > dados/treino.txt
tail -n "$teste" dados/frasesPublico10000.txt > dados/teste.txt
