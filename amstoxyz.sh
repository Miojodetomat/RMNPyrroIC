#!/bin/bash

# Print number of atoms
atom_count=$( sed -n '/Optimized geometry:/,/Total System Charge/p' $1 |  grep -E '^\s*[0-9]+\s+[A-Za-z]' | wc -l)

if [[ "$atom_count" == "0" ]] ; then

atom_count=$( sed -n '/Last geometry (not converged):/,/Total System Charge/p' $1 |  grep -E '^\s*[0-9]+\s+[A-Za-z]' | wc -l)
printf "%d\n" "$atom_count" > ${1::-3}xyz

# Print total charge and energy
printf "%s %s\n" "$(sed -n '/Last geometry (not converged):/,/Total System Charge/p' $1 | tail -n 1)" "$(grep -i 'Energy (hartree) ' $1)" >> ${1::-3}xyz

# Print coordinates
sed -n '/Last geometry (not converged):/,/Total System Charge/p' $1 | grep -E '^\s*[0-9]+\s+[A-Za-z]' | awk '{printf "%-2s %14.8f %14.8f %14.8f\n", $2, $3, $4, $5}' >> ${1::-3}xyz

else

printf "%d\n" "$atom_count" > ${1::-3}xyz

# Print total charge and energy
printf "%s %s\n" "$(sed -n '/Optimized geometry:/,/Total System Charge/p' $1 | tail -n 1)" "$(grep -i 'Energy (hartree) ' $1)" >> ${1::-3}xyz

# Print coordinates
sed -n '/Optimized geometry:/,/Total System Charge/p' $1 | grep -E '^\s*[0-9]+\s+[A-Za-z]' | awk '{printf "%-2s %14.8f %14.8f %14.8f\n", $2, $3, $4, $5}' >> ${1::-3}xyz

fi
