# RTL-to-GDSII Implementation of an Error-Detecting Packet Transceiver

## Table of Contents

1. [Project Objective](#1-project-objective)
2. [Functional and Architectural Specifications](#2-functional-and-architectural-specifications)
3. [System Block Diagram and Module Hierarchy](#3-system-block-diagram-and-module-hierarchy)

---

## 1. Project Objective

Design, verify, and implement a complete physical-layer **15-bit fixed-frame Hamming (15,11) transceiver** from RTL to GDSII, using the **Synopsys ASIC design flow** and the **45nm PDK**.

The system encapsulates 11-bit data into a framed packet, appends systematic Hamming (15,11) parity bits for single- and double-bit error **detection** (no error correction is required), and decodes incoming frames on the receiver side.

---

## 2. Functional and Architectural Specifications

### a) Systematic Hamming (15,11) Codeword Format

Every active transfer on the 15-bit physical link uses the systematic form of the Hamming code. The 11 data bits are the most significant bits and the 4 parity bits are the least significant bits:

```
Codeword[14:0] = {DATA[10:0], P(3), P(2), P(1), P(0)}
```

#### TX Parity Generation Equations

| Parity | Equation |
|--------|----------|
| P(3) | D(0) ⊕ D(1) ⊕ D(2) ⊕ D(4) ⊕ D(6) ⊕ D(7) ⊕ D(10) |
| P(2) | D(2) ⊕ D(3) ⊕ D(4) ⊕ D(5) ⊕ D(7) ⊕ D(9) ⊕ D(10) |
| P(1) | D(1) ⊕ D(2) ⊕ D(3) ⊕ D(4) ⊕ D(6) ⊕ D(8) ⊕ D(9) |
| P(0) | D(0) ⊕ D(1) ⊕ D(2) ⊕ D(3) ⊕ D(5) ⊕ D(7) ⊕ D(8) |

#### RX Error Detection (Syndrome Check)

- The receiver recomputes parity from `DATA[10:0]` and XORs it with the received `PARITY[3:0]` to form a 4-bit syndrome `S[3:0]`.
- If `S[3:0] == 4'b0000` → the word is valid (`word_err = 0`).
- If `S[3:0] != 4'b0000` → an error is detected (`word_err = 1`).

### b) Fixed 2-Word Packet Framing

The physical link (`tx_link_out[14:0]` / `rx_link_in[14:0]`) operates as a continuous synchronous stream. When idle, the transmitter drives `15'h0000`. When triggered by `tx_start`, it transmits **2 consecutive 15-bit words**:

| Cycle  | Field   | Codeword[14:4] (Data) | Codeword[3:0] (Parity) | Description                         |
|--------|---------|-----------------------|------------------------|-------------------------------------|
| Idle   | IDLE    | `11'h000`             | `4'h0`                 | No active frame                     |
| Word 0 | HDR     | `11'h7EB`             | `P(11'h7EB)`           | Start-of-frame synchronization header |
| Word 1 | PAYLOAD | `tx_data[10:0]`       | `P(tx_data)`           | Single 11-bit user payload          |

---

## 3. System Block Diagram and Module Hierarchy

```mermaid
flowchart LR
    subgraph TOP["Transceiver (Top Level)"]
        direction TB
        subgraph TX["TX"]
            direction TB
            TXFSM["TX FSM"]
            TXFRAME["TX Framing"]
            PGEN["Parity Generator"]
        end
        subgraph RX["RX"]
            direction TB
            RXFSM["RX FSM"]
            HDEC["Header Decoder"]
            PCHK["Parity Check"]
        end
    end

    tx_start --> TX
    tx_data["tx_data[10:0]"] --> TX
    TX --> tx_busy
    TX --> tx_link_out["tx_link_out[14:0]"]

    rx_link_in["rx_link_in[14:0]"] --> RX
    RX --> rx_data["rx_data[10:0]"]
    RX --> rx_valid
    RX --> rx_error

    clk --> TOP
    rst_n --> TOP
```

### Port List

| Port                 | Direction | Description                         |
|----------------------|-----------|-------------------------------------|
| `clk`                | Input     | System clock                        |
| `rst_n`              | Input     | Active-low reset                    |
| `tx_start`           | Input     | Triggers packet transmission        |
| `tx_data[10:0]`      | Input     | 11-bit payload                      |
| `tx_busy`            | Output    | High while the TX is transmitting   |
| `tx_link_out[14:0]`  | Output    | Encoded 15-bit link output          |
| `rx_link_in[14:0]`   | Input     | Encoded 15-bit link input           |
| `rx_data[10:0]`      | Output    | Captured received payload           |
| `rx_valid`           | Output    | Asserted when header/data is valid  |
| `rx_error`           | Output    | Asserted when a parity error is detected |

### a) Transmitter + Parity Generator

- Implements the TX FSM.
- Reads `tx_data[10:0]` when `tx_start` is asserted, outputs the encoded header on cycle 1, and the encoded payload on cycle 2 to `tx_link_out[14:0]`.
- After transmission, the TX returns to `TX_IDLE` if `tx_start` is de-asserted.
- `tx_busy` is asserted whenever the TX is transmitting.

### b) Receiver + Header Decoder + Syndrome Checker

- Implements the RX FSM.
- Monitors `rx_link_in[14:0]`. If the header is detected without errors in its parity bits, the RX is ready for data reception and `rx_valid` is asserted. Otherwise, `rx_error` is asserted if the header parity bits are not correct.
- After header detection, the RX captures `rx_data[10:0]`, checks the data parity bits, and asserts `rx_error` if an error is detected or `rx_valid` if no errors are detected.
- After receiving the data bits, the RX returns to monitoring for the next packet.
