% RSA encryption
% 1) n = p x q p,n are prime numbers
% 2) phi(n) = (p - 1) x (q - 1) - Eulers totient
% 3) 1 < e < phi(n) - choose e
% 4) Should be gcd(e, phi(n)) == 1
% 5) Find d such that d x e ≡ 1 mod phi(n)

% Keypairs: pubkey  (n, e)
%           privkey (n, d)

% M - plaintext
% C = M^e mod n - encryption
% M = C^d mod n - decryption

clc;
clear all;
disp('RSA algorithm');

function d = modinv(e, phi)
    % uses EEA to find the modular inverse.
    e = sym(e);
    phi = sym(phi);
    [g, x, ~] = gcd(e, phi);
    if g ~= 1
        error('Inverse does not exist');
    end
    d = mod(x, phi);
end

fid = fopen('primes_1024.txt', 'r');
primes = sym.empty;
while ~feof(fid)
    line = fgetl(fid);
    if ischar(line)
        primes(end+1) = sym(line);
    end
end
fclose(fid);

idx = randi(length(primes));
p = primes(idx);
primes(idx) = []; 

idx = randi(length(primes));
q = primes(idx);
primes(idx) = []; 

n = p * q;
phi = (p - 1) * (q - 1);

e = sym(65537);

d = modinv(e, phi);

disp("Public key (n,e):");
disp([n, e]);
disp("Private exponent d:");
disp(d);

msg_str = input('\nEnter message: ', 's');
msg_bytes = double(msg_str);
msg_val = sym(0);
for i = 1:length(msg_bytes)
    msg_val = msg_val * 256 + msg_bytes(i);
end
fprintf('Message as integer: \n%s\n', char(msg_val));

C = powermod(msg_val, e, n); % Encryption
disp("Ciphertext C:");
disp(C);

M_decrypted = powermod(C, d, n); % Decryption
disp("Decrypted message M:");
disp(M_decrypted);

tmp = M_decrypted;
recovered_bytes = [];
while tmp > 0
    b = mod(tmp, 256);
    recovered_bytes = [double(b) recovered_bytes];
    tmp = floor(tmp / 256);
end
msg_out = char(recovered_bytes);
disp("Dcrypted reconstructed message M:")
disp(msg_out)
