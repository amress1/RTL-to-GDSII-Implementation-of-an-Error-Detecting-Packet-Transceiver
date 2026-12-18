`timescale 1ns/1ps

module rx_tb;

    reg         clk;
    reg         rst_n;
    reg  [14:0] rx_link_in;
    wire [10:0] rx_data;
    wire        rx_valid;
    wire        rx_error;

    integer errors;

    rx dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .rx_link_in (rx_link_in),
        .rx_data    (rx_data),
        .rx_valid   (rx_valid),
        .rx_error   (rx_error)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check_rx;
        input [8*30-1:0] name;
        input [14:0]     hdr_cw;
        input [14:0]     pay_cw;
        input            exp_hdr_err;
        input            exp_pay_err;
        input [10:0]     exp_data;
        reg              hdr_ok, pay_ok, idle_ok;
        begin
            // Send header
            @(negedge clk);
            rx_link_in = hdr_cw;

            // Check header result, send payload
            @(negedge clk);
            hdr_ok     = exp_hdr_err ? (!rx_valid && rx_error) : (rx_valid && !rx_error);
            rx_link_in = pay_cw;

            // Check payload result, return link to IDLE
            @(negedge clk);
            if (exp_hdr_err)
                pay_ok = 1'b1;
            else if (exp_pay_err)
                pay_ok = (!rx_valid && rx_error);
            else
                pay_ok = (rx_valid && !rx_error && (rx_data == exp_data));
            rx_link_in = 15'h0000;

            // Check idle (no false trigger)
            @(negedge clk);
            idle_ok = (!rx_valid && !rx_error);

            if (hdr_ok && pay_ok && idle_ok) begin
                $display("%-30s | RX_DATA=0x%03h | PASS", name, rx_data);
            end else begin
                $display("%-30s | RX_DATA=0x%03h | FAIL", name, rx_data);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("rx_tb.vcd");
        $dumpvars(0, rx_tb);

        errors     = 0;
        rst_n      = 1'b0;
        rx_link_in = 15'h0000;

        repeat (2) @(negedge clk);
        rst_n = 1'b1;

        $display("---------------------------------------------------------");
        $display("%-30s | %-13s | %s", "RX Test Case", "RX Output", "Result");
        $display("---------------------------------------------------------");

        check_rx("1. Clean Packet (0x2A5)",      15'h7EBE, 15'h2A58, 1'b0, 1'b0, 11'h2A5);
        check_rx("2. 1-bit Error in Header",     15'h7E3E, 15'h2A58, 1'b1, 1'b0, 11'h000);
        check_rx("3. 1-bit Error in Payload",    15'h7EBE, 15'h2A5C, 1'b0, 1'b1, 11'h2A5);
        check_rx("4. 2-bit Error in Payload",    15'h7EBE, 15'h2E5A, 1'b0, 1'b1, 11'h2E5);
        check_rx("5. Payload == Header (0x7EB)", 15'h7EBE, 15'h7EBE, 1'b0, 1'b0, 11'h7EB);

        $display("---------------------------------------------------------");
        if (errors == 0) $display("ALL RX TESTS PASSED!");
        else             $display("FAILED: %0d error(s)", errors);
        $finish;
    end

endmodule