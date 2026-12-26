
module tx ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input clk, rst_n, tx_start;
  output tx_busy;
  wire   state_1_, N16, N17, N18, N19, N21, N22, N26, N27, N28, N29, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n160, n170, n180,
         n190, n20, n210, n220, n23, n24, n25, n260, n270, n280, n290, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n2, n62;
  wire   [10:0] tx_data_reg;

  DFFR_X1 state_reg_0_ ( .D(n24), .CK(clk), .RN(rst_n), .QN(n25) );
  DFFR_X1 tx_data_reg_reg_10_ ( .D(n4), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[10]), .QN(n5) );
  DFFR_X1 tx_data_reg_reg_9_ ( .D(n59), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[9]), .QN(n6) );
  DFFR_X1 tx_data_reg_reg_8_ ( .D(n7), .CK(clk), .RN(rst_n), .Q(tx_data_reg[8]), .QN(n8) );
  DFFR_X1 tx_data_reg_reg_7_ ( .D(n60), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[7]), .QN(n9) );
  DFFR_X1 tx_data_reg_reg_4_ ( .D(n14), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[4]), .QN(n15) );
  DFFR_X1 tx_data_reg_reg_3_ ( .D(n160), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[3]), .QN(n170) );
  DFFR_X1 tx_data_reg_reg_0_ ( .D(n210), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[0]), .QN(n220) );
  DFFR_X1 state_reg_1_ ( .D(n61), .CK(clk), .RN(rst_n), .Q(state_1_), .QN(n3)
         );
  SDFFR_X1 tx_busy_reg ( .D(n3), .SI(tx_start), .SE(n25), .CK(clk), .RN(rst_n), 
        .Q(tx_busy) );
  SDFFR_X1 tx_link_out_reg_0_ ( .D(n61), .SI(1'b0), .SE(n56), .CK(clk), .RN(
        rst_n), .Q(tx_link_out[0]) );
  XOR2_X1 U57 ( .A(n42), .B(n43), .Z(n41) );
  XOR2_X1 U58 ( .A(n46), .B(n47), .Z(n45) );
  XOR2_X1 U59 ( .A(n48), .B(n49), .Z(n47) );
  XOR2_X1 U60 ( .A(tx_data_reg[9]), .B(tx_data_reg[7]), .Z(n50) );
  XOR2_X1 U61 ( .A(n52), .B(n53), .Z(n51) );
  XOR2_X1 U62 ( .A(n54), .B(n43), .Z(n53) );
  XOR2_X1 U63 ( .A(n57), .B(n48), .Z(n56) );
  XOR2_X1 U64 ( .A(tx_data_reg[1]), .B(tx_data_reg[2]), .Z(n54) );
  DFFR_X1 tx_link_out_reg_8_ ( .D(n2), .CK(clk), .RN(rst_n), .Q(tx_link_out[8]) );
  DFFR_X1 tx_link_out_reg_6_ ( .D(N21), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[6]) );
  DFFR_X1 tx_link_out_reg_13_ ( .D(N28), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[13]) );
  DFFR_X1 tx_link_out_reg_11_ ( .D(N26), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[11]) );
  DFFR_X1 tx_link_out_reg_4_ ( .D(N19), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[4]) );
  DFFR_X1 tx_link_out_reg_2_ ( .D(N17), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[2]) );
  DFFR_X1 tx_link_out_reg_14_ ( .D(N29), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[14]) );
  DFFR_X1 tx_link_out_reg_12_ ( .D(N27), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[12]) );
  DFFR_X1 tx_link_out_reg_7_ ( .D(N22), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[7]) );
  DFFR_X1 tx_link_out_reg_3_ ( .D(N18), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[3]) );
  DFFR_X1 tx_link_out_reg_1_ ( .D(N16), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[1]) );
  DFFR_X1 tx_link_out_reg_10_ ( .D(n11), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[10]) );
  DFFR_X1 tx_link_out_reg_9_ ( .D(n13), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[9]) );
  DFFR_X1 tx_link_out_reg_5_ ( .D(n20), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[5]) );
  DFFR_X1 tx_data_reg_reg_6_ ( .D(n10), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[6]) );
  DFFR_X1 tx_data_reg_reg_5_ ( .D(n12), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[5]) );
  DFFR_X1 tx_data_reg_reg_2_ ( .D(n180), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[2]) );
  DFFR_X1 tx_data_reg_reg_1_ ( .D(n190), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[1]) );
  AND2_X1 U4 ( .A1(tx_data_reg[4]), .A2(n61), .ZN(n2) );
  INV_X1 U5 ( .A(n290), .ZN(n24) );
  INV_X1 U6 ( .A(n61), .ZN(n23) );
  NOR2_X1 U7 ( .A1(state_1_), .A2(n25), .ZN(n61) );
  NAND2_X1 U8 ( .A1(tx_start), .A2(n25), .ZN(n62) );
  NAND2_X1 U9 ( .A1(tx_start), .A2(n25), .ZN(n290) );
  XNOR2_X1 U10 ( .A(n58), .B(n54), .ZN(n44) );
  XNOR2_X1 U11 ( .A(tx_data_reg[0]), .B(tx_data_reg[7]), .ZN(n58) );
  XNOR2_X1 U12 ( .A(tx_data_reg[6]), .B(n15), .ZN(n43) );
  XNOR2_X1 U13 ( .A(tx_data_reg[8]), .B(n44), .ZN(n57) );
  XNOR2_X1 U14 ( .A(tx_data_reg[5]), .B(n170), .ZN(n48) );
  OAI22_X1 U15 ( .A1(n62), .A2(n270), .B1(n24), .B2(n9), .ZN(n60) );
  INV_X1 U16 ( .A(tx_data[7]), .ZN(n270) );
  XNOR2_X1 U17 ( .A(tx_data_reg[9]), .B(n8), .ZN(n55) );
  OAI22_X1 U18 ( .A1(n290), .A2(n260), .B1(n24), .B2(n6), .ZN(n59) );
  INV_X1 U19 ( .A(tx_data[9]), .ZN(n260) );
  XNOR2_X1 U20 ( .A(tx_data_reg[2]), .B(n5), .ZN(n49) );
  OAI21_X1 U21 ( .B1(n51), .B2(n23), .A(n62), .ZN(N16) );
  XNOR2_X1 U22 ( .A(tx_data_reg[3]), .B(n55), .ZN(n52) );
  OAI21_X1 U23 ( .B1(n41), .B2(n23), .A(n62), .ZN(N18) );
  XNOR2_X1 U24 ( .A(tx_data_reg[10]), .B(n44), .ZN(n42) );
  OAI21_X1 U25 ( .B1(n170), .B2(n23), .A(n62), .ZN(N22) );
  OAI21_X1 U26 ( .B1(n8), .B2(n23), .A(n62), .ZN(N27) );
  OAI21_X1 U27 ( .B1(n5), .B2(n23), .A(n62), .ZN(N29) );
  OAI21_X1 U28 ( .B1(n45), .B2(n23), .A(n290), .ZN(N17) );
  XNOR2_X1 U29 ( .A(tx_data_reg[4]), .B(n50), .ZN(n46) );
  OAI21_X1 U30 ( .B1(n220), .B2(n23), .A(n290), .ZN(N19) );
  OAI21_X1 U31 ( .B1(n9), .B2(n23), .A(n290), .ZN(N26) );
  OAI21_X1 U32 ( .B1(n6), .B2(n23), .A(n290), .ZN(N28) );
  AND2_X1 U33 ( .A1(tx_data_reg[2]), .A2(n61), .ZN(N21) );
  INV_X1 U34 ( .A(n37), .ZN(n210) );
  AOI22_X1 U35 ( .A1(n24), .A2(tx_data[0]), .B1(n62), .B2(tx_data_reg[0]), 
        .ZN(n37) );
  INV_X1 U36 ( .A(n36), .ZN(n190) );
  AOI22_X1 U37 ( .A1(n24), .A2(tx_data[1]), .B1(n62), .B2(tx_data_reg[1]), 
        .ZN(n36) );
  INV_X1 U38 ( .A(n35), .ZN(n180) );
  AOI22_X1 U39 ( .A1(n24), .A2(tx_data[2]), .B1(n290), .B2(tx_data_reg[2]), 
        .ZN(n35) );
  INV_X1 U40 ( .A(n34), .ZN(n160) );
  AOI22_X1 U41 ( .A1(n24), .A2(tx_data[3]), .B1(n62), .B2(tx_data_reg[3]), 
        .ZN(n34) );
  INV_X1 U42 ( .A(n33), .ZN(n14) );
  AOI22_X1 U43 ( .A1(n24), .A2(tx_data[4]), .B1(n290), .B2(tx_data_reg[4]), 
        .ZN(n33) );
  INV_X1 U44 ( .A(n32), .ZN(n12) );
  AOI22_X1 U45 ( .A1(n24), .A2(tx_data[5]), .B1(n62), .B2(tx_data_reg[5]), 
        .ZN(n32) );
  INV_X1 U46 ( .A(n31), .ZN(n10) );
  AOI22_X1 U47 ( .A1(n24), .A2(tx_data[6]), .B1(n290), .B2(tx_data_reg[6]), 
        .ZN(n31) );
  INV_X1 U48 ( .A(n30), .ZN(n7) );
  AOI22_X1 U49 ( .A1(n24), .A2(tx_data[8]), .B1(n62), .B2(tx_data_reg[8]), 
        .ZN(n30) );
  INV_X1 U50 ( .A(n280), .ZN(n4) );
  AOI22_X1 U51 ( .A1(n24), .A2(tx_data[10]), .B1(n290), .B2(tx_data_reg[10]), 
        .ZN(n280) );
  INV_X1 U52 ( .A(n40), .ZN(n20) );
  AOI21_X1 U53 ( .B1(tx_data_reg[1]), .B2(n61), .A(n24), .ZN(n40) );
  INV_X1 U54 ( .A(n39), .ZN(n13) );
  AOI21_X1 U55 ( .B1(tx_data_reg[5]), .B2(n61), .A(n24), .ZN(n39) );
  INV_X1 U56 ( .A(n38), .ZN(n11) );
  AOI21_X1 U65 ( .B1(tx_data_reg[6]), .B2(n61), .A(n24), .ZN(n38) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   state, N5, N29, n1, n2, n3, n4, n500, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n290, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n501, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62, n63;

  DFFR_X1 rx_data_reg_10_ ( .D(n61), .CK(clk), .RN(rst_n), .Q(rx_data[10]), 
        .QN(n40) );
  DFFR_X1 rx_data_reg_9_ ( .D(n60), .CK(clk), .RN(rst_n), .Q(rx_data[9]), .QN(
        n41) );
  DFFR_X1 rx_data_reg_8_ ( .D(n59), .CK(clk), .RN(rst_n), .Q(rx_data[8]), .QN(
        n42) );
  DFFR_X1 rx_data_reg_7_ ( .D(n58), .CK(clk), .RN(rst_n), .Q(rx_data[7]), .QN(
        n43) );
  DFFR_X1 rx_data_reg_6_ ( .D(n57), .CK(clk), .RN(rst_n), .Q(rx_data[6]), .QN(
        n44) );
  DFFR_X1 rx_data_reg_5_ ( .D(n56), .CK(clk), .RN(rst_n), .Q(rx_data[5]), .QN(
        n45) );
  DFFR_X1 rx_data_reg_4_ ( .D(n55), .CK(clk), .RN(rst_n), .Q(rx_data[4]), .QN(
        n46) );
  DFFR_X1 rx_data_reg_3_ ( .D(n54), .CK(clk), .RN(rst_n), .Q(rx_data[3]), .QN(
        n47) );
  DFFR_X1 rx_data_reg_2_ ( .D(n53), .CK(clk), .RN(rst_n), .Q(rx_data[2]), .QN(
        n48) );
  DFFR_X1 rx_data_reg_1_ ( .D(n52), .CK(clk), .RN(rst_n), .Q(rx_data[1]), .QN(
        n49) );
  DFFR_X1 rx_data_reg_0_ ( .D(n51), .CK(clk), .RN(rst_n), .Q(rx_data[0]), .QN(
        n501) );
  OAI22_X1 U3 ( .A1(n1), .A2(n2), .B1(state), .B2(n501), .ZN(n51) );
  OAI22_X1 U4 ( .A1(n2), .A2(n3), .B1(state), .B2(n49), .ZN(n52) );
  OAI22_X1 U5 ( .A1(n2), .A2(n4), .B1(state), .B2(n48), .ZN(n53) );
  INV_X1 U6 ( .A(rx_link_in[6]), .ZN(n4) );
  OAI22_X1 U7 ( .A1(n2), .A2(n500), .B1(state), .B2(n47), .ZN(n54) );
  OAI22_X1 U8 ( .A1(n2), .A2(n6), .B1(state), .B2(n46), .ZN(n55) );
  INV_X1 U9 ( .A(rx_link_in[8]), .ZN(n6) );
  OAI22_X1 U10 ( .A1(n2), .A2(n7), .B1(state), .B2(n45), .ZN(n56) );
  OAI22_X1 U11 ( .A1(n2), .A2(n8), .B1(state), .B2(n44), .ZN(n57) );
  OAI22_X1 U12 ( .A1(n2), .A2(n9), .B1(state), .B2(n43), .ZN(n58) );
  OAI22_X1 U13 ( .A1(n2), .A2(n10), .B1(state), .B2(n42), .ZN(n59) );
  OAI22_X1 U14 ( .A1(n2), .A2(n11), .B1(state), .B2(n41), .ZN(n60) );
  INV_X1 U15 ( .A(rx_link_in[13]), .ZN(n11) );
  OAI22_X1 U16 ( .A1(n2), .A2(n12), .B1(state), .B2(n40), .ZN(n61) );
  INV_X1 U17 ( .A(n13), .ZN(n62) );
  OAI21_X1 U18 ( .B1(N29), .B2(n2), .A(n13), .ZN(N5) );
  NAND3_X1 U19 ( .A1(n14), .A2(n15), .A3(n16), .ZN(n13) );
  NOR4_X1 U20 ( .A1(n17), .A2(n9), .A3(n7), .A4(n8), .ZN(n16) );
  INV_X1 U21 ( .A(rx_link_in[10]), .ZN(n8) );
  INV_X1 U22 ( .A(rx_link_in[11]), .ZN(n9) );
  NAND3_X1 U23 ( .A1(rx_link_in[13]), .A2(rx_link_in[12]), .A3(rx_link_in[14]), 
        .ZN(n17) );
  NOR3_X1 U25 ( .A1(n500), .A2(n1), .A3(n3), .ZN(n14) );
  INV_X1 U26 ( .A(rx_link_in[5]), .ZN(n3) );
  INV_X1 U27 ( .A(rx_link_in[7]), .ZN(n500) );
  NAND4_X1 U29 ( .A1(n18), .A2(n19), .A3(n20), .A4(n21), .ZN(N29) );
  XOR2_X1 U30 ( .A(n22), .B(n23), .Z(n21) );
  XOR2_X1 U31 ( .A(rx_link_in[12]), .B(rx_link_in[0]), .Z(n23) );
  XNOR2_X1 U32 ( .A(n25), .B(n24), .ZN(n22) );
  XOR2_X1 U33 ( .A(n26), .B(n27), .Z(n20) );
  XOR2_X1 U34 ( .A(rx_link_in[13]), .B(n28), .Z(n27) );
  XOR2_X1 U35 ( .A(rx_link_in[7]), .B(rx_link_in[1]), .Z(n28) );
  XOR2_X1 U36 ( .A(n290), .B(n30), .Z(n26) );
  XOR2_X1 U37 ( .A(n10), .B(n31), .Z(n290) );
  INV_X1 U38 ( .A(rx_link_in[12]), .ZN(n10) );
  XOR2_X1 U39 ( .A(n32), .B(n33), .Z(n19) );
  XOR2_X1 U40 ( .A(n24), .B(n34), .Z(n33) );
  XOR2_X1 U41 ( .A(rx_link_in[13]), .B(rx_link_in[11]), .Z(n34) );
  XNOR2_X1 U42 ( .A(n7), .B(rx_link_in[7]), .ZN(n24) );
  INV_X1 U43 ( .A(rx_link_in[9]), .ZN(n7) );
  XOR2_X1 U44 ( .A(n35), .B(n36), .Z(n32) );
  XOR2_X1 U45 ( .A(rx_link_in[8]), .B(rx_link_in[6]), .Z(n36) );
  XOR2_X1 U46 ( .A(n12), .B(rx_link_in[2]), .Z(n35) );
  XOR2_X1 U47 ( .A(n37), .B(n38), .Z(n18) );
  XOR2_X1 U48 ( .A(n25), .B(n30), .Z(n38) );
  XOR2_X1 U49 ( .A(rx_link_in[10]), .B(rx_link_in[8]), .Z(n30) );
  XNOR2_X1 U50 ( .A(n39), .B(n31), .ZN(n25) );
  XOR2_X1 U51 ( .A(rx_link_in[5]), .B(rx_link_in[6]), .Z(n31) );
  XOR2_X1 U52 ( .A(n1), .B(rx_link_in[11]), .Z(n39) );
  INV_X1 U53 ( .A(rx_link_in[4]), .ZN(n1) );
  XOR2_X1 U54 ( .A(n12), .B(rx_link_in[3]), .Z(n37) );
  INV_X1 U55 ( .A(rx_link_in[14]), .ZN(n12) );
  DFFR_X1 rx_error_reg ( .D(N29), .CK(clk), .RN(rst_n), .Q(rx_error) );
  DFFR_X1 state_reg ( .D(n62), .CK(clk), .RN(rst_n), .Q(state), .QN(n2) );
  DFFR_X1 rx_valid_reg ( .D(N5), .CK(clk), .RN(rst_n), .Q(rx_valid) );
  OR3_X1 U24 ( .A1(rx_link_in[6]), .A2(rx_link_in[8]), .A3(state), .ZN(n63) );
  NOR2_X1 U28 ( .A1(N29), .A2(n63), .ZN(n15) );
endmodule


module transceiver_top ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out, 
        rx_link_in, rx_data, rx_valid, rx_error );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n, tx_start;
  output tx_busy, rx_valid, rx_error;


  tx u_tx ( .clk(clk), .rst_n(rst_n), .tx_start(tx_start), .tx_data(tx_data), 
        .tx_busy(tx_busy), .tx_link_out(tx_link_out) );
  rx u_rx ( .clk(clk), .rst_n(rst_n), .rx_link_in(rx_link_in), .rx_data(
        rx_data), .rx_valid(rx_valid), .rx_error(rx_error) );
endmodule

