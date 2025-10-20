# Example of RSA cipher, implemented in MATLAB.

Requires a list of precomputed primes (MATLAB is slow when it comes to generation of primes).
Script uses RNG to choose p and q from the list, ensure that it's long enough for better security.

To generate primes:

./bin/primegen 512 10 primes.txt

First arg - prime lenght in bits
Second arg - number of primes in the list
Last arg - output file

# How to build:

1. Dependencies
Debian:
sudo apt install libgmp-dev

Arch:
pacman -S mingw-w64-x86_64-gmp

Fedora:
sudo dnf install gmp gmp-devel

2. Build

gcc primegen.c -lgmp -o primegen

# DISCLAIMER! AUTHOR DOESN'T HOLD ANY RESPONSIBILITY FOR ANY CONSEQUENCES OF USING THIS CODE.
# THIS CODE WAS DONE FOR EDUCATIONAL PURPOSES AND PROVIDED WITHOUT ANY WARRANTIES.
# THIS IS NOT A RELIABLE CRYPTOGRAPHY PROGRAM, USE THIS ONLY FOR FUN AND EDUCATIONAL PURPOSES.


