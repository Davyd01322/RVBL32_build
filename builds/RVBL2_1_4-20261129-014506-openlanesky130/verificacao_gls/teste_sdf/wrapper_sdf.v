`timescale 1ns/1ps

module celula_base (
    input A,
    output Y
);
    assign Y = A;
endmodule

module celula (
    input A,
    output Y
);
    celula_base base (
        .A(A),
        .Y(Y)
    );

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
        $sdf_annotate("wrapper.sdf", dut);

        $monitor("tempo=%0t a=%b y=%b", $time, a, y);

        a = 0;
        #10 a = 1;
        #10 a = 0;
        #10 $finish;
    end
endmodule
