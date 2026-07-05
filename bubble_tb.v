`timescale 1s/1ms

module bubble_tb;

// inputs
reg [7:0] i0;
reg [7:0] i1;
reg [7:0] i2;
reg [7:0] i3;

// outputs
wire [7:0] o0;
wire [7:0] o1;
wire [7:0] o2;
wire [7:0] o3;

bubble4 bubble4_inst( // instance of bubble4 module
    .i0(i0),
    .i1(i1),
    .i2(i2),
    .i3(i3),
    .o0(o0),
    .o1(o1),
    .o2(o2),
    .o3(o3)
);

initial begin

    $display("Testing bubble4 module");
    
    $display("Descending Input");
    i0 = 4; i1 = 3; i2 = 2; i3 = 1;
    #10;
    $display("%d %d %d %d", o0, o1, o2, o3);

    $display("Ascending Input");
    i0 = 1; i1 = 2; i2 = 3; i3 = 4;
    #10;
    $display("%d %d %d %d", o0, o1, o2, o3);

    $display("Random Input 1 (3 1 4 2)");
    i0 = 3; i1 = 1; i2 = 4; i3 = 2;
    #10;
    $display("%d %d %d %d", o0, o1, o2, o3);

    $display("Random Input 2 (1 3 2 4)");
    i0 = 1; i1 = 3; i2 = 2; i3 = 4;
    #10;
    $display("%d %d %d %d", o0, o1, o2, o3);

    $finish;
end

endmodule