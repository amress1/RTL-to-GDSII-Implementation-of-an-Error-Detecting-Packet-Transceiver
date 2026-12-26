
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

  DFFR_X1 tx_data_reg_reg_10_ ( .D(n4), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[10]), .QN(n5) );
  DFFR_X1 tx_data_reg_reg_9_ ( .D(n59), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[9]), .QN(n6) );
  DFFR_X1 tx_data_reg_reg_8_ ( .D(n7), .CK(clk), .RN(rst_n), .Q(tx_data_reg[8]), .QN(n8) );
  DFFR_X1 tx_data_reg_reg_7_ ( .D(n60), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[7]), .QN(n9) );
  DFFR_X1 tx_data_reg_reg_6_ ( .D(n10), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[6]) );
  DFFR_X1 tx_data_reg_reg_5_ ( .D(n12), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[5]) );
  DFFR_X1 tx_data_reg_reg_4_ ( .D(n14), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[4]), .QN(n15) );
  DFFR_X1 tx_data_reg_reg_3_ ( .D(n160), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[3]), .QN(n170) );
  DFFR_X1 tx_data_reg_reg_2_ ( .D(n180), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[2]) );
  DFFR_X1 tx_data_reg_reg_1_ ( .D(n190), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[1]) );
  DFFR_X1 tx_data_reg_reg_0_ ( .D(n210), .CK(clk), .RN(rst_n), .Q(
        tx_data_reg[0]), .QN(n220) );
  DFFR_X1 state_reg_1_ ( .D(n61), .CK(clk), .RN(rst_n), .Q(state_1_), .QN(n3)
         );
  SDFFR_X1 tx_busy_reg ( .D(n3), .SI(tx_start), .SE(n25), .CK(clk), .RN(rst_n), 
        .Q(tx_busy) );
  DFFR_X1 tx_link_out_reg_14_ ( .D(N29), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[14]) );
  DFFR_X1 tx_link_out_reg_13_ ( .D(N28), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[13]) );
  DFFR_X1 tx_link_out_reg_12_ ( .D(N27), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[12]) );
  DFFR_X1 tx_link_out_reg_11_ ( .D(N26), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[11]) );
  DFFR_X1 tx_link_out_reg_7_ ( .D(N22), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[7]) );
  DFFR_X1 tx_link_out_reg_4_ ( .D(N19), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[4]) );
  DFFR_X1 tx_link_out_reg_3_ ( .D(N18), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[3]) );
  DFFR_X1 tx_link_out_reg_2_ ( .D(N17), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[2]) );
  DFFR_X1 tx_link_out_reg_1_ ( .D(N16), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[1]) );
  SDFFR_X1 tx_link_out_reg_0_ ( .D(n61), .SI(1'b0), .SE(n56), .CK(clk), .RN(
        rst_n), .Q(tx_link_out[0]) );
  DFFR_X1 tx_link_out_reg_10_ ( .D(n11), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[10]) );
  DFFR_X1 tx_link_out_reg_9_ ( .D(n13), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[9]) );
  DFFR_X1 tx_link_out_reg_6_ ( .D(N21), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[6]) );
  DFFR_X1 tx_link_out_reg_5_ ( .D(n20), .CK(clk), .RN(rst_n), .Q(
        tx_link_out[5]) );
  INV_X2 U54 ( .A(n290), .ZN(n24) );
  XOR2_X1 U57 ( .A(n42), .B(n43), .Z(n41) );
  XOR2_X1 U58 ( .A(n46), .B(n47), .Z(n45) );
  XOR2_X1 U59 ( .A(n48), .B(n49), .Z(n47) );
  XOR2_X1 U60 ( .A(tx_data_reg[9]), .B(tx_data_reg[7]), .Z(n50) );
  XOR2_X1 U61 ( .A(n52), .B(n53), .Z(n51) );
  XOR2_X1 U62 ( .A(n54), .B(n43), .Z(n53) );
  XOR2_X1 U63 ( .A(n57), .B(n48), .Z(n56) );
  XOR2_X1 U64 ( .A(tx_data_reg[1]), .B(tx_data_reg[2]), .Z(n54) );
  DFFR_X1 tx_link_out_reg_8_ ( .D(n2), .CK(clk), .RN(rst_n), .Q(tx_link_out[8]) );
  DFFR_X1 state_reg_0_ ( .D(n24), .CK(clk), .RN(rst_n), .QN(n25) );
  NAND2_X1 U4 ( .A1(tx_start), .A2(n25), .ZN(n290) );
  AND2_X1 U5 ( .A1(tx_data_reg[4]), .A2(n61), .ZN(n2) );
  INV_X1 U6 ( .A(n61), .ZN(n23) );
  NOR2_X1 U7 ( .A1(state_1_), .A2(n25), .ZN(n61) );
  NAND2_X1 U8 ( .A1(tx_start), .A2(n25), .ZN(n62) );
  XNOR2_X1 U9 ( .A(n58), .B(n54), .ZN(n44) );
  XNOR2_X1 U10 ( .A(tx_data_reg[0]), .B(tx_data_reg[7]), .ZN(n58) );
  XNOR2_X1 U11 ( .A(tx_data_reg[6]), .B(n15), .ZN(n43) );
  XNOR2_X1 U12 ( .A(tx_data_reg[8]), .B(n44), .ZN(n57) );
  XNOR2_X1 U13 ( .A(tx_data_reg[5]), .B(n170), .ZN(n48) );
  INV_X1 U14 ( .A(n37), .ZN(n210) );
  AOI22_X1 U15 ( .A1(n24), .A2(tx_data[0]), .B1(n62), .B2(tx_data_reg[0]), 
        .ZN(n37) );
  INV_X1 U16 ( .A(n36), .ZN(n190) );
  AOI22_X1 U17 ( .A1(n24), .A2(tx_data[1]), .B1(n62), .B2(tx_data_reg[1]), 
        .ZN(n36) );
  INV_X1 U18 ( .A(n35), .ZN(n180) );
  AOI22_X1 U19 ( .A1(n24), .A2(tx_data[2]), .B1(n290), .B2(tx_data_reg[2]), 
        .ZN(n35) );
  INV_X1 U20 ( .A(n34), .ZN(n160) );
  AOI22_X1 U21 ( .A1(n24), .A2(tx_data[3]), .B1(n62), .B2(tx_data_reg[3]), 
        .ZN(n34) );
  INV_X1 U22 ( .A(n33), .ZN(n14) );
  AOI22_X1 U23 ( .A1(n24), .A2(tx_data[4]), .B1(n290), .B2(tx_data_reg[4]), 
        .ZN(n33) );
  INV_X1 U24 ( .A(n32), .ZN(n12) );
  AOI22_X1 U25 ( .A1(n24), .A2(tx_data[5]), .B1(n62), .B2(tx_data_reg[5]), 
        .ZN(n32) );
  INV_X1 U26 ( .A(n31), .ZN(n10) );
  AOI22_X1 U27 ( .A1(n24), .A2(tx_data[6]), .B1(n290), .B2(tx_data_reg[6]), 
        .ZN(n31) );
  INV_X1 U28 ( .A(n30), .ZN(n7) );
  AOI22_X1 U29 ( .A1(n24), .A2(tx_data[8]), .B1(n62), .B2(tx_data_reg[8]), 
        .ZN(n30) );
  INV_X1 U30 ( .A(n280), .ZN(n4) );
  AOI22_X1 U31 ( .A1(n24), .A2(tx_data[10]), .B1(n290), .B2(tx_data_reg[10]), 
        .ZN(n280) );
  OAI22_X1 U32 ( .A1(n62), .A2(n270), .B1(n24), .B2(n9), .ZN(n60) );
  INV_X1 U33 ( .A(tx_data[7]), .ZN(n270) );
  XNOR2_X1 U34 ( .A(tx_data_reg[9]), .B(n8), .ZN(n55) );
  OAI22_X1 U35 ( .A1(n290), .A2(n260), .B1(n24), .B2(n6), .ZN(n59) );
  INV_X1 U36 ( .A(tx_data[9]), .ZN(n260) );
  XNOR2_X1 U37 ( .A(tx_data_reg[2]), .B(n5), .ZN(n49) );
  OAI21_X1 U38 ( .B1(n41), .B2(n23), .A(n62), .ZN(N18) );
  XNOR2_X1 U39 ( .A(tx_data_reg[10]), .B(n44), .ZN(n42) );
  OAI21_X1 U40 ( .B1(n51), .B2(n23), .A(n62), .ZN(N16) );
  XNOR2_X1 U41 ( .A(tx_data_reg[3]), .B(n55), .ZN(n52) );
  OAI21_X1 U42 ( .B1(n170), .B2(n23), .A(n62), .ZN(N22) );
  OAI21_X1 U43 ( .B1(n8), .B2(n23), .A(n62), .ZN(N27) );
  OAI21_X1 U44 ( .B1(n5), .B2(n23), .A(n62), .ZN(N29) );
  OAI21_X1 U45 ( .B1(n45), .B2(n23), .A(n290), .ZN(N17) );
  XNOR2_X1 U46 ( .A(tx_data_reg[4]), .B(n50), .ZN(n46) );
  OAI21_X1 U47 ( .B1(n220), .B2(n23), .A(n290), .ZN(N19) );
  OAI21_X1 U48 ( .B1(n9), .B2(n23), .A(n290), .ZN(N26) );
  OAI21_X1 U49 ( .B1(n6), .B2(n23), .A(n290), .ZN(N28) );
  AND2_X1 U50 ( .A1(tx_data_reg[2]), .A2(n61), .ZN(N21) );
  INV_X1 U51 ( .A(n40), .ZN(n20) );
  AOI21_X1 U52 ( .B1(tx_data_reg[1]), .B2(n61), .A(n24), .ZN(n40) );
  INV_X1 U53 ( .A(n39), .ZN(n13) );
  AOI21_X1 U55 ( .B1(tx_data_reg[5]), .B2(n61), .A(n24), .ZN(n39) );
  INV_X1 U56 ( .A(n38), .ZN(n11) );
  AOI21_X1 U65 ( .B1(tx_data_reg[6]), .B2(n61), .A(n24), .ZN(n38) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   N5, n4, n6, n9, n11, n36, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         net668, net669, net671, net763, net1125, net1169, n30, net646, net785,
         net784, net657, net655, net1170, n35, n32, n29, n28, n27, n20, n12,
         n10, net650, net640, net1180, net1173, net1148, n8, n510, n3, n16,
         n14, n1, net663, net662, n21, n19, n13, net651, net649, n18, net1265,
         net1264, net1261, n2, n7, n15;

  DFFR_X1 rx_error_reg ( .D(net669), .CK(clk), .RN(rst_n), .Q(rx_error) );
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
  DFFR_X1 rx_data_reg_4_ ( .D(n55), .CK(clk), .RN(rst_n), .Q(rx_data[4]), .QN(
        n46) );
  DFFR_X1 rx_data_reg_3_ ( .D(n54), .CK(clk), .RN(rst_n), .Q(rx_data[3]), .QN(
        n47) );
  DFFR_X1 rx_data_reg_2_ ( .D(n53), .CK(clk), .RN(rst_n), .Q(rx_data[2]), .QN(
        n48) );
  DFFR_X1 rx_data_reg_1_ ( .D(n52), .CK(clk), .RN(rst_n), .Q(rx_data[1]), .QN(
        n49) );
  DFFR_X1 rx_data_reg_0_ ( .D(n51), .CK(clk), .RN(rst_n), .Q(rx_data[0]), .QN(
        n50) );
  OAI22_X1 U5 ( .A1(net763), .A2(n4), .B1(net1125), .B2(n48), .ZN(n53) );
  INV_X1 U6 ( .A(net671), .ZN(n4) );
  OAI22_X1 U8 ( .A1(net763), .A2(n6), .B1(net1125), .B2(n46), .ZN(n55) );
  OAI22_X1 U12 ( .A1(net763), .A2(n9), .B1(net1125), .B2(n43), .ZN(n58) );
  OAI22_X1 U14 ( .A1(net763), .A2(n11), .B1(net1125), .B2(n41), .ZN(n60) );
  INV_X1 U15 ( .A(rx_link_in[13]), .ZN(n11) );
  DFFR_X2 rx_valid_reg ( .D(N5), .CK(clk), .RN(rst_n), .Q(rx_valid) );
  INV_X1 U9 ( .A(rx_link_in[8]), .ZN(n6) );
  XOR2_X1 U44 ( .A(n35), .B(n36), .Z(n32) );
  OAI22_X1 U13 ( .A1(net763), .A2(n10), .B1(net1125), .B2(n42), .ZN(n59) );
  INV_X1 U38 ( .A(rx_link_in[12]), .ZN(n10) );
  XOR2_X1 U34 ( .A(rx_link_in[13]), .B(n28), .Z(n27) );
  OAI22_X1 U16 ( .A1(net763), .A2(n12), .B1(net1125), .B2(n40), .ZN(n61) );
  XOR2_X1 U46 ( .A(n12), .B(rx_link_in[2]), .Z(n35) );
  XOR2_X1 U45 ( .A(rx_link_in[8]), .B(net671), .Z(n36) );
  OAI22_X1 U11 ( .A1(net763), .A2(n8), .B1(net1125), .B2(n44), .ZN(n57) );
  INV_X1 U21 ( .A(rx_link_in[10]), .ZN(n8) );
  OAI22_X1 U7 ( .A1(net763), .A2(n510), .B1(net1125), .B2(n47), .ZN(n54) );
  OAI22_X1 U3 ( .A1(n1), .A2(net763), .B1(net1125), .B2(n50), .ZN(n51) );
  OAI22_X1 U4 ( .A1(net763), .A2(n3), .B1(net1125), .B2(n49), .ZN(n52) );
  NOR3_X1 U25 ( .A1(n510), .A2(n1), .A3(n3), .ZN(n14) );
  DFFR_X1 rx_data_reg_5_ ( .D(n56), .CK(clk), .RN(rst_n), .Q(rx_data[5]), .QN(
        n45) );
  DFFR_X1 state_reg ( .D(net668), .CK(clk), .RN(rst_n), .Q(net1125), .QN(
        net763) );
  INV_X1 U55 ( .A(rx_link_in[14]), .ZN(n12) );
  XOR2_X1 U49 ( .A(rx_link_in[10]), .B(rx_link_in[8]), .Z(n30) );
  AND3_X1 U10 ( .A1(net640), .A2(n16), .A3(n14), .ZN(net663) );
  INV_X1 U17 ( .A(rx_link_in[1]), .ZN(n15) );
  XNOR2_X1 U18 ( .A(rx_link_in[7]), .B(rx_link_in[9]), .ZN(net1169) );
  NOR3_X1 U19 ( .A1(net1148), .A2(n8), .A3(n7), .ZN(n16) );
  NAND2_X1 U20 ( .A1(rx_link_in[11]), .A2(n2), .ZN(net1148) );
  XNOR2_X1 U22 ( .A(n15), .B(rx_link_in[7]), .ZN(n28) );
  XNOR2_X1 U23 ( .A(net1169), .B(net1170), .ZN(net785) );
  XNOR2_X1 U24 ( .A(rx_link_in[13]), .B(rx_link_in[11]), .ZN(net1170) );
  XNOR2_X1 U26 ( .A(net1169), .B(net650), .ZN(net1173) );
  INV_X1 U27 ( .A(rx_link_in[9]), .ZN(n7) );
  INV_X1 U28 ( .A(rx_link_in[4]), .ZN(n1) );
  INV_X1 U29 ( .A(rx_link_in[7]), .ZN(n510) );
  OAI22_X1 U30 ( .A1(net763), .A2(n7), .B1(n45), .B2(net1125), .ZN(n56) );
  INV_X1 U31 ( .A(rx_link_in[11]), .ZN(n9) );
  XNOR2_X1 U32 ( .A(net1264), .B(net1265), .ZN(net1261) );
  XOR2_X1 U33 ( .A(rx_link_in[5]), .B(rx_link_in[6]), .Z(net1264) );
  XNOR2_X1 U35 ( .A(rx_link_in[11]), .B(rx_link_in[4]), .ZN(net1265) );
  XNOR2_X1 U36 ( .A(net1261), .B(n30), .ZN(net649) );
  XNOR2_X1 U37 ( .A(net1261), .B(net1173), .ZN(net1180) );
  XNOR2_X1 U39 ( .A(net649), .B(net651), .ZN(n18) );
  XOR2_X1 U40 ( .A(n12), .B(rx_link_in[3]), .Z(net651) );
  AND4_X2 U41 ( .A1(n18), .A2(n21), .A3(n20), .A4(n19), .ZN(net662) );
  BUF_X1 U42 ( .A(n18), .Z(net655) );
  OAI21_X1 U43 ( .B1(net763), .B2(net646), .A(n13), .ZN(N5) );
  NAND4_X1 U47 ( .A1(net655), .A2(n19), .A3(n20), .A4(n21), .ZN(net646) );
  NAND2_X1 U48 ( .A1(net662), .A2(net663), .ZN(n13) );
  INV_X1 U50 ( .A(net1180), .ZN(n21) );
  XNOR2_X1 U51 ( .A(net657), .B(n27), .ZN(n20) );
  XNOR2_X1 U52 ( .A(n32), .B(net785), .ZN(n19) );
  AND2_X1 U53 ( .A1(net662), .A2(net663), .ZN(net668) );
  AND3_X1 U54 ( .A1(rx_link_in[13]), .A2(rx_link_in[12]), .A3(rx_link_in[14]), 
        .ZN(n2) );
  XNOR2_X1 U56 ( .A(rx_link_in[12]), .B(rx_link_in[0]), .ZN(net650) );
  INV_X1 U57 ( .A(rx_link_in[5]), .ZN(n3) );
  NOR3_X1 U58 ( .A1(net671), .A2(rx_link_in[8]), .A3(net1125), .ZN(net640) );
  BUF_X2 U59 ( .A(rx_link_in[6]), .Z(net671) );
  XNOR2_X1 U60 ( .A(n29), .B(n30), .ZN(net657) );
  XNOR2_X1 U61 ( .A(n10), .B(net784), .ZN(n29) );
  XNOR2_X1 U62 ( .A(rx_link_in[5]), .B(rx_link_in[6]), .ZN(net784) );
  CLKBUF_X1 U63 ( .A(net646), .Z(net669) );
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

