module tx (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        tx_start,
    input  wire [10:0] tx_data,
    output reg         tx_busy,
    output reg  [14:0] tx_link_out
);

    localparam [1:0] TX_IDLE    = 2'b00,
                     TX_HDR     = 2'b01,
                     TX_PAYLOAD = 2'b10;

    localparam [14:0] HDR_CW = 15'h7EBE; // {11'h7EB, P(11'h7EB)=4'hE}

    reg  [1:0]  state;
    reg  [10:0] tx_data_reg;
    wire [3:0]  p_payload;

    assign p_payload[3] = tx_data_reg[0] ^ tx_data_reg[1] ^ tx_data_reg[2] ^ tx_data_reg[4] ^ tx_data_reg[6] ^ tx_data_reg[7] ^ tx_data_reg[10];
    assign p_payload[2] = tx_data_reg[2] ^ tx_data_reg[3] ^ tx_data_reg[4] ^ tx_data_reg[5] ^ tx_data_reg[7] ^ tx_data_reg[9] ^ tx_data_reg[10];
    assign p_payload[1] = tx_data_reg[1] ^ tx_data_reg[2] ^ tx_data_reg[3] ^ tx_data_reg[4] ^ tx_data_reg[6] ^ tx_data_reg[8] ^ tx_data_reg[9];
    assign p_payload[0] = tx_data_reg[0] ^ tx_data_reg[1] ^ tx_data_reg[2] ^ tx_data_reg[3] ^ tx_data_reg[5] ^ tx_data_reg[7] ^ tx_data_reg[8];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state       <= TX_IDLE;
            tx_data_reg <= 11'h000;
            tx_busy     <= 1'b0;
            tx_link_out <= 15'h0000;
        end else begin
            case (state)
                TX_IDLE: begin
                    if (tx_start) begin
                        state       <= TX_HDR;
                        tx_data_reg <= tx_data;
                        tx_busy     <= 1'b1;
                        tx_link_out <= HDR_CW;
                    end else begin
                        state       <= TX_IDLE;
                        tx_busy     <= 1'b0;
                        tx_link_out <= 15'h0000;
                    end
                end

                TX_HDR: begin
                    state       <= TX_PAYLOAD;
                    tx_busy     <= 1'b1;
                    tx_link_out <= {tx_data_reg, p_payload};
                end

                TX_PAYLOAD: begin
                    if (tx_start) begin
                        state       <= TX_HDR;
                        tx_data_reg <= tx_data;
                        tx_busy     <= 1'b1;
                        tx_link_out <= HDR_CW;
                    end else begin
                        state       <= TX_IDLE;
                        tx_busy     <= 1'b0;
                        tx_link_out <= 15'h0000;
                    end
                end

                default: begin
                    state       <= TX_IDLE;
                    tx_busy     <= 1'b0;
                    tx_link_out <= 15'h0000;
                end
            endcase
        end
    end

endmodule