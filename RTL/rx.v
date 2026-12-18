module rx (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [14:0] rx_link_in,
    output reg  [10:0] rx_data,
    output reg         rx_valid,
    output reg         rx_error
);

    localparam RX_HDR  = 1'b0,
               RX_DATA = 1'b1;

    localparam [10:0] HDR_DATA = 11'h7EB;

    reg state;

    wire [10:0] in_data   = rx_link_in[14:4];
    wire [3:0]  in_parity = rx_link_in[3:0];
    wire [3:0]  p_calc;
    wire [3:0]  syndrome;
    wire        word_err;

    assign p_calc[3] = in_data[0] ^ in_data[1] ^ in_data[2] ^ in_data[4] ^ in_data[6] ^ in_data[7] ^ in_data[10];
    assign p_calc[2] = in_data[2] ^ in_data[3] ^ in_data[4] ^ in_data[5] ^ in_data[7] ^ in_data[9] ^ in_data[10];
    assign p_calc[1] = in_data[1] ^ in_data[2] ^ in_data[3] ^ in_data[4] ^ in_data[6] ^ in_data[8] ^ in_data[9];
    assign p_calc[0] = in_data[0] ^ in_data[1] ^ in_data[2] ^ in_data[3] ^ in_data[5] ^ in_data[7] ^ in_data[8];

    // Syndrome check
    assign syndrome = p_calc ^ in_parity;
    assign word_err = (syndrome != 4'b0000);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= RX_HDR;
            rx_data  <= 11'h000;
            rx_valid <= 1'b0;
            rx_error <= 1'b0;
        end else begin
            case (state)
                RX_HDR: begin
                    if ((in_data == HDR_DATA) && !word_err) begin
                        state    <= RX_DATA;
                        rx_valid <= 1'b1;
                        rx_error <= 1'b0;
                    end else if (word_err) begin
                        state    <= RX_HDR;
                        rx_valid <= 1'b0;
                        rx_error <= 1'b1;
                    end else begin
                        state    <= RX_HDR;
                        rx_valid <= 1'b0;
                        rx_error <= 1'b0;
                    end
                end

                RX_DATA: begin
                    state   <= RX_HDR;
                    rx_data <= in_data;
                    if (word_err) begin
                        rx_valid <= 1'b0;
                        rx_error <= 1'b1;
                    end else begin
                        rx_valid <= 1'b1;
                        rx_error <= 1'b0;
                    end
                end

                default: begin
                    state    <= RX_HDR;
                    rx_valid <= 1'b0;
                    rx_error <= 1'b0;
                end
            endcase
        end
    end

endmodule