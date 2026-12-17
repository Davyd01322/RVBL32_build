`timescale 1ns/1ps

module tb;

    reg CLK;
    reg D;
    wire Q;

    supply1 VPWR;
    supply0 VGND;
    supply1 VPB;
    supply0 VNB;

    sky130_fd_sc_hd__dfxtp_1 dut (
        .Q(Q),
        .CLK(CLK),
        .D(D),
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPB),
        .VNB(VNB)
    );

    always #5 CLK = ~CLK;

    initial begin
        $sdf_annotate("dfxtp.sdf", dut);

        $monitor(
            "tempo=%0.3f ns CLK=%b D=%b Q=%b",
            $realtime, CLK, D, Q
        );

        CLK = 0;
        D = 1;

        #10 D = 0;
        #10 D = 1;
        #10 $finish;
    end

endmodule
