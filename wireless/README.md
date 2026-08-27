# Wireless Notice Board Using Verilog

## Project Description

The Wireless Notice Board is a digital system designed using Verilog HDL. It receives characters through a wireless communication interface and stores them in a message register for display.

## Features

* Verilog HDL implementation
* 128-bit message storage
* 8-bit character input
* Reset functionality
* Valid-data input control
* Simulation testbench included

## Inputs

| Signal     |  Width | Description                   |
| ---------- | -----: | ----------------------------- |
| `clk`      |  1 bit | Clock signal                  |
| `reset`    |  1 bit | Reset signal                  |
| `rx_valid` |  1 bit | Indicates valid received data |
| `rx_data`  | 8 bits | Received character            |

## Output

| Signal    |    Width | Description                 |
| --------- | -------: | --------------------------- |
| `message` | 128 bits | Stored notice-board message |

## Working

1. The wireless receiver provides an 8-bit character through `rx_data`.
2. `rx_valid` indicates that the character is valid.
3. On every valid character, the previous message shifts by 8 bits.
4. The new character is added to the message.
5. The complete message can be connected to a display module in a hardware implementation.

## Example

Input characters:

```text
H E L L O
```

Output:

```text
HELLO
```

## Files

```text
wireless-notice-board/
│
├── wireless_notice_board.v
├── wireless_notice_board_tb.v
└── README.md
```

## Simulation

The testbench sends the message `HELLO` character by character and displays the resulting message using `$display`.

## Tools

* Verilog HDL
* Icarus Verilog / ModelSim / Vivado
* GTKWave (optional)

## Applications

* College notice boards
* School announcements
* Office information displays
* Railway/bus information systems
* Wireless message display systems

## Conclusion

This project demonstrates how a wireless message can be received and stored digitally using Verilog HDL. It can be extended by adding a UART receiver, Bluetooth/Wi-Fi interface, and LCD or LED matrix display.
