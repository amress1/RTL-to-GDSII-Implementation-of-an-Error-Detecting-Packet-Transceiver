clear; clc;

%% Inspect known codeword (0x7EB) to verify bit ordering & PDF parity equations
hdr = hex2dec('7EB');
D = bitget(hdr, 1:11);
p = [ ...
    mod(sum(D([1 2 3 4 6 8 9])),   2), ... % P(0)
    mod(sum(D([2 3 4 5 7 9 10])),  2), ... % P(1)
    mod(sum(D([3 4 5 6 8 10 11])), 2), ... % P(2)
    mod(sum(D([1 2 3 5 7 8 11])),  2)  ... % P(3)
];

cw_manual = bitor(bitshift(bitand(hdr, 2047), 4), p * [1; 2; 4; 8]);

cw_builtin = encode(bitget(hdr, 11:-1:1), 15, 11, 'hamming'); % [P3..P0, D10..D0]

fprintf('encode()         (0x7EB) : %s\n', num2str(cw_builtin, '%d'));
fprintf('Manual XOR       (0x7EB) : %s\n', num2str(bitget(cw_manual, 15:-1:1), '%d'));
fprintf('hamming_tx       (0x7EB) : %s\n', num2str(bitget(hamming_tx(hdr), 15:-1:1), '%d'));