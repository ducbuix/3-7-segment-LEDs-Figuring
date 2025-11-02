module ADDER_BY_3(
    input wire [3:0] I,
    output wire [3:0] D
);
    // This module is used to add 3 to the input if the input >= 5
    // if (input >= 5) output = input + 3 else out = in
    assign D = (I >= 4'b0101) ? I + 4'b0011 : I;
    
endmodule