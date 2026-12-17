`timescale 1ns/1ps

module leaf (
    input  wire A,
    output wire Y
);
    assign Y = A;
endmodule

module top (
    input  wire A,
    output wire Y
);
    wire n;

    assign n = A;
    leaf u1 (
        .A(n),
        .Y(Y)
    );
endmodule

module tb;
    reg A = 0;
    wire Y;

    top dut (
        .A(A),
        .Y(Y)
    );

    initial begin
        $sdf_annotate("interconnect.sdf", dut);

        $monitor("tempo=%0.3f ns A=%b Y=%b", $realtime, A, Y);

        #10 A = 1;
        #10 A = 0;
        #10 $finish;
    end
endmodule
