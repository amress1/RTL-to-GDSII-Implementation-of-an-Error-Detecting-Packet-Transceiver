clear; clc;

%% Simulate Error-Free, 1-Bit Error, and 2-Bit Error Cases
hdr = hex2dec('7EB');

tests = {
    'Clean Header (0x7EB)',    hdr,            0;
    'Clean Payload (0x2A5)',   hex2dec('2A5'), 0;
    '1-bit Error in Header',   hdr,            bitshift(1, 7);
    '1-bit Error in Payload',  hex2dec('2A5'), bitshift(1, 2);
    '2-bit Error in Payload',  hex2dec('2A5'), bitor(bitshift(1, 10), bitshift(1, 1));
    'Clean Payload == Header', hdr,            0;
};

fprintf('%-25s | %-6s | %-6s | %-4s | %-8s\n', 'Case', 'TX_CW', 'RX_CW', 'Syn', 'word_err');
fprintf('%s\n', repmat('-', 1, 60));

for i = 1:size(tests, 1)
    name     = tests{i, 1};
    data     = tests{i, 2};
    err_mask = tests{i, 3};

    tx_cw = hamming_tx(data);
    rx_cw = bitxor(tx_cw, err_mask);
    [~, syn, word_err] = hamming_rx(rx_cw);

    fprintf('%-25s | 0x%04X | 0x%04X | 0x%X  | %d\n', name, tx_cw, rx_cw, syn, word_err);
end