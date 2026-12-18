function [data, syn, word_err] = hamming_rx(cw)
    data = bitshift(bitand(cw, 32767), -4);
    [~, p_calc] = hamming_tx(data);
    p_rx = bitget(cw, 1:4);
    syn = bitxor(p_calc, p_rx) * [1; 2; 4; 8];
    word_err = (syn ~= 0);
end