```verilog
//=========================================================
// 4-to-2 Encoder
//=========================================================
// Description:
// Converts one of four active input lines into a
// corresponding 2-bit binary output.
//
// Input : D[3:0]
// Output: Y[1:0]
// Valid : Indicates whether any input is active
//
// Assumption:
// Only one input should be HIGH at a time.
//=========================================================

module encoder_4to2 (
    input  wire [3:0] D,
    output wire [1:0] Y,
    output wire       valid
);

    assign Y[1] = D[2] | D[3];
    assign Y[0] = D[1] | D[3];

    assign valid = |D;

endmodule
```
