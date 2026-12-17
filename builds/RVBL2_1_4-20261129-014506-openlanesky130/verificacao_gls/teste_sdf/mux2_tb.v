`timescale 1ns/1ps

module tb;

    reg A0, A1, S;
    wire X;

    supply1 VPWR;
    supply0 VGND;
    supply1 VPB;
    supply0 VNB;

    sky130_fd_sc_hd__mux2_1 dut (
        .A0(A0),
        .A1(A1),
        .S(S),
        .X(X),
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPB),
        .VNB(VNB)
    );

    initial begin
        $sdf_annotate("mux2.sdf", dut);

        $monitor("tempo=%0t A0=%b A1=%b S=%b X=%b",
                 $time, A0, A1, S, X);

        A0 = 0;
        A1 = 0;
        S = 0;

        #10 A0 = 1;
        #10 A0 = 0;
        #10 $finish;
    end

endmodule
