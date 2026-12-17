
`timescale 1ns/1ps

module tb_top_gls;

    reg clk_i = 0;
    reg rst_i = 1;
    reg rx_i  = 1;

    wire tx_o;

    // Alimentação da biblioteca Sky130
    supply1 VPWR;
    supply0 VGND;

    // Barramento GPIO bidirecional
    tri [7:0] pins_io;

    // Estímulos externos para os GPIOs
    reg [7:0] gpio_ext_data = 8'h00;
    reg [7:0] gpio_ext_oe   = 8'h00;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin
            assign pins_io[i] =
                gpio_ext_oe[i] ? gpio_ext_data[i] : 1'bz;
        end
    endgenerate

    // Clock de 50 MHz
    always #10 clk_i = ~clk_i;

    top dut (
        .VPWR   (VPWR),
        .VGND   (VGND),
        .clk_i  (clk_i),
        .rst_i  (rst_i),
        .rx_i   (rx_i),
        .tx_o   (tx_o),
        .pins_io(pins_io)
    );

    integer cycle;

    initial begin
        $dumpfile("tb_top_gls.vcd");
        $dumpvars(0, tb_top_gls);

        $display("========================================");
        $display(" INICIO DA SIMULACAO GATE-LEVEL");
        $display("========================================");

        // Reset ativo em nível alto
        rst_i = 1;
        repeat (5) @(posedge clk_i);

        @(negedge clk_i);
        rst_i = 0;

        $display("[%0t] Reset liberado", $time);

        // Verificação da conexão rx_i -> tx_o
        repeat (5) @(negedge clk_i);

        if (tx_o !== rx_i)
            $display("[ERRO] tx_o diferente de rx_i");
        else
            $display("[OK] Interface rx_i/tx_o");

        // Estímulos na entrada serial
        rx_i = 0;
        #100;
        if (tx_o !== rx_i)
            $display("[ERRO] Falha no teste serial");

        rx_i = 1;
        #100;
        if (tx_o !== rx_i)
            $display("[ERRO] Falha no teste serial");

        // Execução do firmware incorporado à ROM
        rx_i = 1;

        for (cycle = 0; cycle < 3000; cycle = cycle + 1)
            @(posedge clk_i);

        $display("========================================");
        $display(" FIM DA SIMULACAO");
        $display(" Ciclos executados: %0d", cycle);
        $display(" GPIO: %b", pins_io);
        $display(" TX: %b", tx_o);
        $display("========================================");

        $finish;
    end

endmodule
