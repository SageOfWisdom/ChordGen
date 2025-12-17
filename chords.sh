#!/bin/bash

chordi=0
chordarray=()
while IFS=, read -r col1 col2 col3 col4 col5
do
   chordarray[$chordi]="$col1$col2$col3$col4$col5"
   (( chordi++ ))
done < chords.csv

while true;do
   clear
   array_length=${#chordarray[@]}
   randi=$((RANDOM % array_length))
   chord=${chordarray[randi]}
   figlet "${chord:0:6}"
   for((i=6;i<${#chord};i++));do

      if [[ $i -eq 6 || $i -eq 12 || $i -eq 18 || $i -eq 24 ]];then
         echo "Var $(( i % 5 ))" #Only 4 variations
         for ((j=0;j<=12;j++));do
            if [[ $j -eq 1 ]];then
               echo -n " "
            fi
            mod_val=$((j % 10))
            echo -n "$mod_val "
         done
         echo
      fi

      for((j=0;j<=14;j++));do
         if [[ $j -eq 1 ]];then
            echo -n "||"
         fi
         convj=$( printf "%x" $j)
         if [[ "$convj" == ${chord:i:1} ]];then
            echo -n "+"
         else
            echo -n "_"
         fi
         if [[ $j -gt 0 ]];then
                 echo -n "|"
         fi
      done
   echo
   done
   read
done
