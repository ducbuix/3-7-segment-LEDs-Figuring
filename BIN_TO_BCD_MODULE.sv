module BIN_TO_BCD_MODULE(
    input [8:0] I,
    output wire [3:0] hundreds, tens, ones
);
// Implementation of BCD algorithm, schema is on paper

// Define internal signal
// Input signals for adders
wire [3:0] x0, x1, x2, x3, x4, x5, x6, x7, x8;
// Output signals for adders
wire [3:0] y0, y1, y2, y3, y4, y5, y6, y7, y8;

// Wiring

assign x0 = {1'b0, I[8:6]};
assign x1 = {y0[2:0], I[5]};
assign x2 = {y1[2:0], I[4]};
assign x3 = {y2[2:0], I[3]};
assign x4 = {1'b0, y0[3], y1[3], y2[3]};
assign x5 = {y3[2:0], I[2]};
assign x6 = {y4[2:0], y3[3]};
assign x7 = {y5[2:0] , I[1]};
assign x8 = {y6[2:0] , y5[3]};

// ADDER
ADDER_BY_3 ADD0(.I(x0), .D(y0));
ADDER_BY_3 ADD1(.I(x1), .D(y1));
ADDER_BY_3 ADD2(.I(x2), .D(y2));
ADDER_BY_3 ADD3(.I(x3), .D(y3));
ADDER_BY_3 ADD4(.I(x4), .D(y4));
ADDER_BY_3 ADD5(.I(x5), .D(y5));
ADDER_BY_3 ADD6(.I(x6), .D(y6));
ADDER_BY_3 ADD7(.I(x7), .D(y7));
ADDER_BY_3 ADD8(.I(x8), .D(y8));

// Bring to output 

assign hundreds = {1'b0, y4[3], y6[3], y8[3]};
assign tens = {y8[2:0] , y7[3]};
assign ones = {y7[2:0] , I[0]};


endmodule