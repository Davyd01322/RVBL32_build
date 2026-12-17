`timescale 1ns/1ps

module tb;

    reg CLK;
    reg D;
    reg SET_B;
    wire Q;

    supply1 VPWR;
    supply0 VGND;
    supply1 VPB;
    supply0 VNB;

    sky130_fd_sc_hd__dfstp_1 dut (
        .Q(Q),
        .CLK(CLK),
        .D(D),
        .SET_B(SET_B),
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPB),
        .VNB(VNB)
    );

    initial begin
        $sdf_annotate("dfstp_set.sdf", dut);

        $monitor(
            "tempo=%0.3f ns CLK=%b D=%b SET_B=%b Q=%b",
            $realtime, CLK, D, SET_B, Q
        );

        CLK = 0;
        D = 0;
        SET_B = 1;

        #2 CLK = 1;
        #1 CLK = 0;

        #2 SET_B = 0;

        #10 SET_B = 1;

        #10 $finish;
    end

endmodule
