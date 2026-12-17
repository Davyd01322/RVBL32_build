`timescale 1ns/1ps

module leaf(input A, output Y);
    assign Y = A;
endmodule

module top(input A, output Y);
    wire n;

    assign n = A;
    leaf u1(.A(n), .Y(Y));
endmodule

module tb;
    reg A;
    wire Y;

    top dut(.A(A), .Y(Y));

    initial begin
        $sdf_annotate("interconnect_test.sdf", dut);

        $monitor("t=%0.3f ns A=%b Y=%b", $realtime, A, Y);

        A = 0;
        #2 A = 1;
        #10 A = 0;
        #10 $finish;
    end
endmodule
