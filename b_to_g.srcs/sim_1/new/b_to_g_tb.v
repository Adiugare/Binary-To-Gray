`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: bin_to_g_tb
// Description: Simple Testbench for Binary to Gray Code Converter
//////////////////////////////////////////////////////////////////////////////////

module b_to_g_tb();
    reg  [7:0] bin;
    wire [7:0] gray;

    // Instantiate DUT
    b_to_g uut (
        .bin(bin),
        .gray(gray)
    );

    initial begin
        $display("--------------------------------------------------");
        $display("  Binary(dec) |   Binary   |  Gray Code  | Gray(dec)");
        $display("--------------------------------------------------");

        bin = 8'd0;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd1;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd2;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd3;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd4;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd5;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd6;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd7;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd8;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd9;   #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd10;  #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd20;  #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd50;  #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd100; #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd200; #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);
        bin = 8'd255; #10; $display("     %3d     |  %08b  |  %08b  |   %3d", bin, bin, gray, gray);

        $display("--------------------------------------------------");
        $finish;
    end

endmodule
