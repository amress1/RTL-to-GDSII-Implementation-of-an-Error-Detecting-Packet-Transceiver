`timescale 1ns/1ps

module tx_tb;

    reg         clk;
    reg         rst_n;
    reg         tx_start;
    reg  [10:0] tx_data;
    wire        tx_busy;
    wire [14:0] tx_link_out;

    integer errors;

    tx dut (
        .clk         (clk),
        .rst_n       (rst_n),
        .tx_start    (tx_start),
        .tx_data     (tx_data),
        .tx_busy     (tx_busy),
        .tx_link_out (tx_link_out)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check_tx;
        input [8*30-1:0] name;
        input [10:0]     data_in;
        input [14:0]     exp_pay_cw;
        reg   [14:0]     got_hdr;
        reg   [14:0]     got_pay;
        reg              hdr_ok, pay_ok, idle_ok;
        begin
            @(negedge clk);
            tx_start = 1'b1;
            tx_data  = data_in;

            // Cycle 1: HDR
            @(negedge clk);
            got_hdr  = tx_link_out;
            hdr_ok   = (tx_busy && (tx_link_out == 15'h7EBE));
            tx_start = 1'b0;

            // Cycle 2: PAYLOAD
            @(negedge clk);
            got_pay = tx_link_out;
            pay_ok  = (tx_busy && (tx_link_out == exp_pay_cw));

            // Cycle 3: IDLE
            @(negedge clk);
            idle_ok = (!tx_busy && (tx_link_out == 15'h0000));

            if (hdr_ok && pay_ok && idle_ok) begin
                $display("%-30s | HDR=0x%04h PAY=0x%04h | PASS", name, got_hdr, got_pay);
            end else begin
                $display("%-30s | HDR=0x%04h PAY=0x%04h | FAIL", name, got_hdr, got_pay);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("tx_tb.vcd");
        $dumpvars(0, tx_tb);

        errors   = 0;
        rst_n    = 1'b0;
        tx_start = 1'b0;
        tx_data  = 11'h000;

        repeat (2) @(negedge clk);
        if (tx_busy || (tx_link_out != 15'h0000)) errors = errors + 1;
        rst_n = 1'b1;

        $display("---------------------------------------------------------------");
        $display("%-30s | %-20s | %s", "TX Test Case", "Codewords", "Result");
        $display("---------------------------------------------------------------");

        check_tx("1. Clean Packet (0x2A5)",    11'h2A5, 15'h2A58);
        check_tx("2. Payload == Header (0x7EB)", 11'h7EB, 15'h7EBE);

        // 3. Back-to-back packet (tx_start stays high into TX_PAYLOAD)
        @(negedge clk);
        tx_start = 1'b1; tx_data = 11'h2A5;
        @(negedge clk); // Pkt1 HDR
        tx_data = 11'h7EB;
        @(negedge clk); // Pkt1 PAYLOAD (0x2A58)
        if (!tx_busy || (tx_link_out != 15'h2A58)) errors = errors + 1;
        @(negedge clk); // Pkt2 HDR (0x7EBE) without returning to IDLE
        tx_start = 1'b0;
        if (!tx_busy || (tx_link_out != 15'h7EBE)) errors = errors + 1;
        @(negedge clk); // Pkt2 PAYLOAD (0x7EBE)
        if (!tx_busy || (tx_link_out != 15'h7EBE)) errors = errors + 1;
        @(negedge clk); // IDLE
        if (!tx_busy && (tx_link_out == 15'h0000))
            $display("%-30s | %-20s | PASS", "3. Back-to-Back Packet", "0x2A58 -> 0x7EBE");
        else begin
            $display("%-30s | %-20s | FAIL", "3. Back-to-Back Packet", "0x2A58 -> 0x7EBE");
            errors = errors + 1;
        end

        $display("---------------------------------------------------------------");
        if (errors == 0) $display("ALL TX TESTS PASSED!");
        else             $display("FAILED: %0d error(s)", errors);
        $finish;
    end

endmodule