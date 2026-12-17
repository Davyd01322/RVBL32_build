`timescale 1ns/1ps

module celula (
    input A,
    output Y
);
    assign Y = A;

    specify
        (A => Y) = (0, 0);
    endspecify
endmodule

module tb;
    reg a;
    wire y;

    celula dut (
        .A(a),
        .Y(y)
    );

    initial begin
        $sdf_annotate("teste.sdf", dut);
        $monitor("tempo=%0t a=%b y=%b", $time, a, y);

        a = 0;
        #10 a = 1;
        #10 a = 0;
        #10 $finish;
    end
endmodule
