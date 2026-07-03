module bubble(
    // 8 bit inputs
    input  [7:0] a,
    input  [7:0] b,

    // lower and higher number output
    output [7:0] low,
    output [7:0] high
);

assign low  = (a < b) ? a : b;
assign high = (a < b) ? b : a;

endmodule