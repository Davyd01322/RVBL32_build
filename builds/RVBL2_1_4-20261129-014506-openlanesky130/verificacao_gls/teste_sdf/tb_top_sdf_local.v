
`timescale 1ns/1ps

module tb_top;

    reg clk_i;
    reg rst_i;
    reg rx_i;

    wire tx_o;

    // Alimentação da biblioteca Sky130
    supply1 VPWR;
    supply0 VGND;

    // Barramento bidirecional GPIO
    tri [7:0] pins_io;

    reg [7:0] ext_drive;
    reg [7:0] ext_oe;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin
            assign pins_io[i] = ext_oe[i]
                              ? ext_drive[i] : 1'bz;
        end
    endgenerate

    // DUT: netlist física
    top dut (
        .VPWR   (VPWR),
        .VGND   (VGND),
        .clk_i  (clk_i),
        .rst_i  (rst_i),
        .rx_i   (rx_i),
        .tx_o   (tx_o),
        .pins_io(pins_io)
    );

    // =====================================================
    // MONITORAMENTO INTERNO DA CPU
    // =====================================================

    wire [29:0] pc_raw;

    assign pc_raw = {
        dut.\blk1779_2.B[31] ,
        dut.\blk1779_2.B[30] ,
        dut.\blk1779_2.B[29] ,
        dut.\blk1779_2.B[28] ,
        dut.\blk1779_2.B[27] ,
        dut.\blk1779_2.B[26] ,
        dut.\blk1779_2.B[25] ,
        dut.\blk1779_2.B[24] ,
        dut.\blk1779_2.B[23] ,
        dut.\blk1779_2.B[22] ,
        dut.\blk1779_2.B[21] ,
        dut.\blk1779_2.B[20] ,
        dut.\blk1779_2.B[19] ,
        dut.\blk1779_2.B[18] ,
        dut.\blk1779_2.B[17] ,
        dut.\blk1779_2.B[16] ,
        dut.\blk1779_2.B[15] ,
        dut.\blk1779_2.B[14] ,
        dut.\blk1779_2.B[13] ,
        dut.\blk1779_2.B[12] ,
        dut.\blk1779_2.B[11] ,
        dut.\blk1779_2.B[10] ,
        dut.\blk1779_2.B[9] ,
        dut.\blk1779_2.B[8] ,
        dut.\blk1779_2.B[7] ,
        dut.\blk1779_2.B[6] ,
        dut.\blk1779_2.B[5] ,
        dut.\blk1779_2.B[4] ,
        dut.\blk1779_2.B[3] ,
        dut.\blk1779_2.B[2]
    };

    wire [31:0] pc;
    assign pc = {pc_raw, 2'b00};

    wire [2:0] state;
    assign state = {
        dut.\blk4932_62.state_i[2] ,
        dut.\blk4932_62.state_i[1] ,
        dut.\blk4932_62.state_i[0]
    };

    wire [6:0] opcode;
    assign opcode = {
        dut.\blk4995_44.opcode[6] ,
        dut.\blk4995_44.opcode[5] ,
        dut.\blk4995_44.opcode[4] ,
        dut.\blk4995_44.opcode[3] ,
        dut.\blk4995_44.opcode[2] ,
        dut.\blk4995_44.opcode[1] ,
        dut.\blk4995_44.opcode[0]
    };

    wire [2:0] funct3;
    assign funct3 = {
        dut.\blk4932_62.funct3_i[2] ,
        dut.\blk4932_62.funct3_i[1] ,
        dut.\blk4932_62.funct3_i[0]
    };

    // Ampliação do monitoramento interno do processador
    wire [4:0] rd;
    assign rd = {
        dut.\blk4999_52.i_instruction[11] ,
        dut.\blk4999_52.i_instruction[10] ,
        dut.\blk4999_52.i_instruction[9] ,
        dut.\blk4999_52.i_instruction[8] ,
        dut.\blk4999_52.i_instruction[7]
    };

    wire [4:0] rs1;
    assign rs1 = {
        dut.\blk4999_52.i_instruction[19] ,
        dut.\blk4999_52.i_instruction[18] ,
        dut.\blk4999_52.i_instruction[17] ,
        dut.\blk4999_52.i_instruction[16] ,
        dut.\blk4999_52.i_instruction[15]
    };

    wire [4:0] rs2; 
    assign rs2 = {
        dut.\blk4999_52.i_instruction[24] ,
        dut.\blk4999_52.i_instruction[23] ,
        dut.\blk4999_52.i_instruction[22] ,
        dut.\blk4999_52.i_instruction[21] ,
        dut.\blk4999_52.i_instruction[20]
    };

    wire [6:0] funct7;
    assign funct7 = {
        dut.\blk4995_44.funct7[6] ,
        dut.\blk4995_44.funct7[5] ,
        dut.\blk4995_44.funct7[4] ,
        dut.\blk4995_44.funct7[3] ,
        dut.\blk4995_44.funct7[2] ,
        dut.\blk4995_44.funct7[1] ,
        dut.\blk4995_44.funct7[0]
    };

    // =====================================================
    // REGISTRO DA EXECUCAO
    // =====================================================

    always @(posedge clk_i) begin

        // Amostra 1 ns depois da borda de subida
        #1;

        if (rst_i === 1'b0) begin

            cycle_count = cycle_count + 1;

            if (
                (^pc_raw === 1'bx) ||
                (^state   === 1'bx) ||
                (^opcode  === 1'bx) ||
                (^funct3  === 1'bx)
            ) begin

                $display(
                    "[AVISO] Ciclo %0d: sinal interno com X",
                    cycle_count
                );

            end

            $fdisplay(trace_fd, "%0d,%0t,%08h,%03b,%07b,%02h,%03b,%02h,%02h,%07b,%02h",
                cycle_count,
                $time,
                pc,
                state,
                opcode,
                rd,
                funct3,
                rs1,
                rs2,
                funct7,
                pins_io
            );

        end
    end

    integer trace_fd;
    integer cycle_count;

    // Clock de 100 MHz
    always #5 clk_i = ~clk_i;

    initial begin
        $sdf_annotate("../../results/final/sdf/top.sdf", dut);

        $dumpfile("gls_sdf.vcd");
        $dumpvars(0, tb_top);

                cycle_count = 0;

        trace_fd = $fopen("gls_trace_sdf.csv", "w");

        if (trace_fd == 0) begin
            $display("ERRO: nao foi possivel criar gls_trace_sdf.csv");
            $finish;
        end

        $fdisplay(trace_fd,
            "ciclo,tempo_ps,pc,state,opcode,rd,funct3,rs1,rs2,funct7,gpio");

        clk_i = 0;
        rst_i = 1;
        rx_i = 0;

        ext_drive = 8'h00;
        ext_oe = 8'h00;

        $display("--------------------------------");
        $display("INICIO DA SIMULACAO GLS");
        $display("--------------------------------");

        // Mantém reset ativo
        #100;
        rst_i = 0;

        $display("[%0t ns] Reset desativado", $time);

        // Teste da conexão rx_i -> tx_o
        #20;
        rx_i = 1;
        #10;

        if (tx_o !== 1'b1)
            $display("ERRO: tx_o nao acompanhou rx_i = 1");
        else
            $display("PASSOU: tx_o acompanhou rx_i = 1");

        rx_i = 0;
        #10;

        if (tx_o !== 1'b0)
            $display("ERRO: tx_o nao acompanhou rx_i = 0");
        else
            $display("PASSOU: tx_o acompanhou rx_i = 0");

        // Teste da entrada externa dos GPIOs
        ext_drive = 8'hA5;
        ext_oe = 8'hFF;
        #20;

        if (pins_io !== 8'hA5)
            $display("ERRO: leitura externa dos GPIOs");
        else
            $display("PASSOU: barramento GPIO recebeu 0xA5");

        ext_oe = 8'h00;

        // Permite execução do programa incorporado na ROM
        #100000;

        $display("--------------------------------");
        $display("FIM DA SIMULACAO GLS");
        $display("--------------------------------");

        $fclose(trace_fd);
        $finish;
    end

endmodule
