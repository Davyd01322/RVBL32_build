`timescale 1ns/1ps

module tb;

    reg CLK;
    reg D;
    reg RESET_B;
    wire Q;

    supply1 VPWR;
    supply0 VGND;
    supply1 VPB;
    supply0 VNB;

    sky130_fd_sc_hd__dfrtp_1 dut (
        .Q(Q),
        .CLK(CLK),
        .D(D),
        .RESET_B(RESET_B),
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPB),
        .VNB(VNB)
    );

    initial begin
        $sdf_annotate("dfrtp_reset.sdf", dut);

        $monitor(
            "tempo=%0.3f ns CLK=%b D=%b RESET_B=%b Q=%b",
            $realtime, CLK, D, RESET_B, Q
        );

        CLK = 0;
        D = 1;
        RESET_B = 1;

        #2 CLK = 1;
        #1 CLK = 0;

        #2 RESET_B = 0;

        #10 RESET_B = 1;

        #10 $finish;
    end

endmodule
