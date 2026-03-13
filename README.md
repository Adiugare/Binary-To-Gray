# Binary-To-Gray
A Binary to Gray Code Converter is a combinational logic circuit that converts a standard 8-bit binary number into its equivalent Gray code. In Gray code, only one bit changes between consecutive values, which reduces errors in digital systems.

Conversion Formula
gray[MSB] = bin[MSB]
gray[i]   = bin[i+1] XOR bin[i]

Project Structure
binary_to_gray/
├── bin_to_gray.v        # RTL Source File
├── bin_to_gray_tb.v     # Testbench File
├── .gitignore           # Vivado ignore file
└── README.md            # Project Description

| Decimal | Binary | Gray Code |
|-----|----------|----------|
| 0   | 00000000 | 00000000 |
| 1   | 00000001 | 00000001 |
| 2   | 00000010 | 00000011 |
| 3   | 00000011 | 00000010 |
| 4   | 00000100 | 00000110 |
| 5   | 00000101 | 00000111 |
| 6   | 00000110 | 00000101 |
| 7   | 00000111 | 00000100 |
| 8   | 00001000 | 00001100 |
| 9   | 00001001 | 00001101 |
| 10  | 00001010 | 00001111 |
| 11  | 00001011 | 00001110 |
| 12  | 00001100 | 00001010 |
| 13  | 00001101 | 00001011 |
| 14  | 00001110 | 00001001 |
| 15  | 00001111 | 00001000 |
| 20  | 00010100 | 00011110 |
| 50  | 00110010 | 00101011 |
| 100 | 01100100 | 01010110 |
| 200 | 11001000 | 10101100 |
| 255 | 11111111 | 10000000 |

RTL Code
verilogmodule bin_to_gray(
    input  [7:0] bin,
    output [7:0] gray
);
    assign gray[7] = bin[7];
    assign gray[6] = bin[7] ^ bin[6];
    assign gray[5] = bin[6] ^ bin[5];
    assign gray[4] = bin[5] ^ bin[4];
    assign gray[3] = bin[4] ^ bin[3];
    assign gray[2] = bin[3] ^ bin[2];
    assign gray[1] = bin[2] ^ bin[1];
    assign gray[0] = bin[1] ^ bin[0];
endmodule

Tools Used
ToolVersionVivado2024.1LanguageVerilog HDLTarget FPGAxc7a35tcpg236-1 (Artix-7)SimulatorVivado Simulator

How to Run

Clone the repository

bashgit clone https://github.com/YourName/binary-to-gray.git

Open Vivado → Open Project → select .xpr file
Run Behavioral Simulation
Add signals bin and gray to waveform window


Applications

Rotary Encoders
Error Detection in Digital Communication
Analog to Digital Converters (ADC)
Karnaugh Map Ordering


Key Feature

Only 1 bit changes between consecutive Gray code values — making it more reliable than standard binary in hardware systems.
