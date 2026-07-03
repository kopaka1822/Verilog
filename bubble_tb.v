`timescale 1s/1ms

module bubble_tb;

// inputs
reg  [7:0] a;
reg  [7:0] b;

// outputs
wire [7:0] low;
wire [7:0] high;

bubble bubble_inst( // instance of bubble module
    .a(a),
    .b(b),
    .low(low),
    .high(high)
);

initial begin

    $display("Starting simulation");

    a = 8;
    b = 3;

    #10; // wait 10 time units

    $display("a=%d b=%d -> low=%d high=%d",
             a, b, low, high);

    a = 2;
    b = 9;

    #10; // wait 10 time units

    $display("a=%d b=%d -> low=%d high=%d",
             a, b, low, high);

    a = 5;
    b = 5;

    #10; // wait 10 time units

    $display("a=%d b=%d -> low=%d high=%d",
             a, b, low, high);

    $finish;
end

endmodule