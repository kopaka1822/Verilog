module bubble(
    // 8 bit inputs
    input  [7:0] i0,
    input  [7:0] i1,

    // lower and higher number output
    output [7:0] o0,
    output [7:0] o1
);

assign o0 = (i0 < i1) ? i0 : i1;
assign o1 = (i0 < i1) ? i1 : i0;

endmodule

/////////////////////////////////////////////////////////////////////////////////////////////
///////////////// Bubble 4 //////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////

module bubble4(
    input  [7:0] i0,
    input  [7:0] i1,
    input  [7:0] i2,
    input  [7:0] i3,

    output [7:0] o0,
    output [7:0] o1,
    output [7:0] o2,
    output [7:0] o3
);

// intermediate wires to hold the outputs
wire [7:0] j0, j1, j2, j3, k1, k2;

// i -> j
bubble cmp_it0_0 (
    .i0(i0),
    .i1(i1),
    .o0(j0),
    .o1(j1)
); // => j0 < j1

// sort c d
bubble cmp_it0_1 (
    .i0(i2),
    .i1(i3),
    .o0(j2),
    .o1(j3)
); // => j2 < j3

// j -> k
bubble cmp_it1_0 (
    .i0(j0),
    .i1(j2),
    .o0(o0), // this is the smallest of all four
    .o1(k1)  // needs one extra comparison
);

bubble cmp_it1_1 (
    .i0(j1),
    .i1(j3),
    .o0(k2), // needs to be compared to previous element
    .o1(o3) // this is the largest of all four
);

// last iteration, only one module
bubble cmp_it2_0 (
    .i0(k1),
    .i1(k2),
    .o0(o1), // second smallest
    .o1(o2) // second largest
);

endmodule

/////////////////////////////////////////////////////////////////////////////////////////////
///////////////// Bitonic 8 //////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////

/*
module bitonic8(
    input  [7:0] i0,
    input  [7:0] i1,
    input  [7:0] i2,
    input  [7:0] i3,
    input  [7:0] i4,
    input  [7:0] i5,
    input  [7:0] i6,
    input  [7:0] i7,

    output [7:0] o0,
    output [7:0] o1,
    output [7:0] o2,
    output [7:0] o3,
    output [7:0] o4,
    output [7:0] o5,
    output [7:0] o6,
    output [7:0] o7
);



endmodule*/