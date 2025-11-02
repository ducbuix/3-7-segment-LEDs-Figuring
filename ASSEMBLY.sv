module ASSEMBLY (
    input [8:0] SW,
    output [6:0] HEX0, HEX1, HEX2
);
    // Internal wire
    wire [3:0] hundreds, tens, ones;
    BIN_TO_BCD_MODULE converter(
        .I(SW),
        .hundreds(hundreds),
        .tens(tens),
        .ones(ones)
    );
    LED_7_SEG led0(.I(ones), .HEX0(HEX0));
    LED_7_SEG led1(.I(tens), .HEX0(HEX1));
    LED_7_SEG led2(.I(hundreds), .HEX0(HEX2));
endmodule