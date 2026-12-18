function [cw, p] = hamming_tx(data)
    msg = bitget(data, 11:-1:1);                 % [D10 ... D0]
    cw_mat = encode(msg, 15, 11, 'hamming');     % [P3 P2 P1 P0 D10...D0]
    p = cw_mat(4:-1:1);                          % [P0 P1 P2 P3]
    cw = bitor(bitshift(bitand(data, 2047), 4), p * [1; 2; 4; 8]);
end