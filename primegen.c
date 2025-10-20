#include <stdio.h>
#include <gmp.h>
#include <stdlib.h>
#include <time.h>

void generate_prime(mpz_t prime, gmp_randstate_t state, unsigned int bits) 
{
    mpz_urandomb(prime, state, bits);     // random number with given bit length
    mpz_setbit(prime, bits - 1);          // ensure it's actually bits-long
    mpz_nextprime(prime, prime);          // get next prime >= number
}

int main(int argc, char *argv[]) 
{
    if (argc < 4) 
    {
        fprintf(stderr, "Usage: %s <bits> <count> <outfile>\n", argv[0]);
        return 1;
    }

    unsigned int bits = atoi(argv[1]);
    unsigned int count = atoi(argv[2]);
    const char *outfile = argv[3];

    gmp_randstate_t state;
    mpz_t prime;
    mpz_init(prime);

    // Seed RNG
    gmp_randinit_default(state);
    gmp_randseed_ui(state, (unsigned long) time(NULL));

    FILE *fp = fopen(outfile, "w");
    if (!fp) {
        perror("fopen");
        return 1;
    }

    for (unsigned int i = 0; i < count; i++) 
    {
        generate_prime(prime, state, bits);
        gmp_fprintf(fp, "%Zd\n", prime);   // write prime to file
    }

    fclose(fp);
    mpz_clear(prime);
    gmp_randclear(state);

    printf("Generated %u primes of %u bits -> %s\n", count, bits, outfile);
    return 0;
}
