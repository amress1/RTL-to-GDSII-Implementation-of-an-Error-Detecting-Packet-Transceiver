`timescale 1ns/1ps

module transceiver_tb;

    reg         clk;
    reg         rst_n;
    reg         tx_start;
    reg  [10:0] tx_data;
    wire        tx_busy;
    wire [14:0] tx_link_out;

    reg  [14:0] err_mask;
    wire [14:0] rx_link_in;
    wire [10:0] rx_data;
    wire        rx_valid;
    wire        rx_error;

    integer errors;

    // Channel with bit-error injection
    assign rx_link_in = tx_link_out ^ err_mask;

    transceiver_top dut (
        .clk         (clk),
        .rst_n       (rst_n),
        .tx_start    (tx_start),
        .tx_data     (tx_data),
        .tx_busy     (tx_busy),
        .tx_link_out (tx_link_out),
        .rx_link_in  (rx_link_in),
        .rx_data     (rx_data),
        .rx_valid    (rx_valid),
        .rx_error    (rx_error)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    task run_case;
        input [8*30-1:0] name;
        input [10:0]     data_in;
        input [14:0]     hdr_err;
        input [14:0]     pay_err;
        reg   [14:0]     tx_hdr_cw;
        reg   [14:0]     tx_pay_cw;
        reg              hdr_ok;
        reg              pay_ok;
        begin
            // Launch packet
            @(negedge clk);
            tx_start = 1'b1;
            tx_data  = data_in;
            err_mask = 15'h0000;

            // Cycle 1: Header on tx_link_out
            @(negedge clk);
            tx_start  = 1'b0;
            tx_hdr_cw = tx_link_out;
            err_mask  = hdr_err;

            // Cycle 2: Payload on tx_link_out; RX outputs header result
            @(negedge clk);
            tx_pay_cw = tx_link_out;
            err_mask  = pay_err;
            hdr_ok    = (hdr_err == 0) ? (rx_valid && !rx_error) : (!rx_valid && rx_error);

            // Cycle 3: TX back to IDLE; RX outputs payload result
            @(negedge clk);
            err_mask = 15'h0000;
            if (hdr_err != 0)
                pay_ok = 1'b1; // Header rejected; payload ignored
            else if (pay_err != 0)
                pay_ok = (!rx_valid && rx_error);
            else
                pay_ok = (rx_valid && !rx_error && (rx_data == data_in));

            // Cycle 4: Idle check (verifies no false trigger when payload == 0x7EB)
            @(negedge clk);
            if (!tx_busy && !rx_valid && !rx_error && hdr_ok && pay_ok) begin
                $display("%-30s | HDR=0x%04h PAY=0x%04h | RX_DATA=0x%03h | PASS",
                         name, tx_hdr_cw, tx_pay_cw, rx_data);
            end else begin
                $display("%-30s | HDR=0x%04h PAY=0x%04h | RX_DATA=0x%03h | FAIL",
                         name, tx_hdr_cw, tx_pay_cw, rx_data);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("transceiver_tb.vcd");
        $dumpvars(0, transceiver_tb);

        errors   = 0;
        rst_n    = 1'b0;
        tx_start = 1'b0;
        tx_data  = 11'h000;
        err_mask = 15'h0000;

        repeat (2) @(negedge clk);
        rst_n = 1'b1;

        $display("---------------------------------------------------------------------------");
        $display("%-30s | %-20s | %-13s | %s", "Test Case", "TX Codewords", "RX Output", "Result");
        $display("---------------------------------------------------------------------------");

        // 1. Normal clean packet transmission
        run_case("1. Clean Packet (0x2A5)",      11'h2A5, 15'h0000, 15'h0000);

        // 2. 1-bit error in header (flip bit 7 -> 0x7E3E, matches MATLAB)
        run_case("2. 1-bit Error in Header",     11'h2A5, 15'h0080, 15'h0000);

        // 3. 1-bit error in payload (flip bit 2 -> 0x2A5C, matches MATLAB)
        run_case("3. 1-bit Error in Payload",    11'h2A5, 15'h0000, 15'h0004);

        // 4. 2-bit error in payload (flip bits 10 & 1 -> 0x2E5A, matches MATLAB)
        run_case("4. 2-bit Error in Payload",    11'h2A5, 15'h0000, 15'h0402);

        // 5. Payload data equals header (0x7EB) without false triggering
        run_case("5. Payload == Header (0x7EB)", 11'h7EB, 15'h0000, 15'h0000);

        $display("---------------------------------------------------------------------------");
        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("FAILED: %0d error(s)", errors);

        $finish;
    end

endmodule