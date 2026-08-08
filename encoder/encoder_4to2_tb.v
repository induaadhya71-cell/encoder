```verilog
//=========================================================
// Testbench for 4-to-2 Encoder
//=========================================================

`timescale 1ns/1ps

module encoder_4to2_tb;

    reg  [3:0] D;
    wire [1:0] Y;
    wire       valid;

    // Instantiate the Encoder
    encoder_4to2 uut (
        .D(D),
        .Y(Y),
        .valid(valid)
    );

    // Test procedure
    initial begin

        // Create waveform file
        $dumpfile("waveform.vcd");
        $dumpvars(0, encoder_4to2_tb);

        $display("======================================");
        $display("       4-to-2 ENCODER TESTBENCH       ");
        $display("======================================");
        $display(" Time   D       Y     Valid");
        $display("--------------------------------------");

        // Test 1: D0 active
        D = 4'b0001;
        #10;
        $display(" %0t   %b     %b      %b", $time, D, Y, valid);

        // Test 2: D1 active
        D = 4'b0010;
        #10;
        $display(" %0t   %b     %b      %b", $time, D, Y, valid);

        // Test 3: D2 active
        D = 4'b0100;
        #10;
        $display(" %0t   %b     %b      %b", $time, D, Y, valid);

        // Test 4: D3 active
        D = 4'b1000;
        #10;
        $display(" %0t   %b     %b      %b", $time, D, Y, valid);

        // Test 5: No input active
        D = 4'b0000;
        #10;
        $display(" %0t   %b     %b      %b", $time, D, Y, valid);

        $display("======================================");
        $display("           SIMULATION COMPLETE        ");
        $display("======================================");

        $finish;
    end

endmodule
```
