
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

    wire [31:0] x6_mon;
    assign x6_mon = {
        dut.\blk5006_54.regs[6][31] ,
        dut.\blk5006_54.regs[6][30] ,
        dut.\blk5006_54.regs[6][29] ,
        dut.\blk5006_54.regs[6][28] ,
        dut.\blk5006_54.regs[6][27] ,
        dut.\blk5006_54.regs[6][26] ,
        dut.\blk5006_54.regs[6][25] ,
        dut.\blk5006_54.regs[6][24] ,
        dut.\blk5006_54.regs[6][23] ,
        dut.\blk5006_54.regs[6][22] ,
        dut.\blk5006_54.regs[6][21] ,
        dut.\blk5006_54.regs[6][20] ,
        dut.\blk5006_54.regs[6][19] ,
        dut.\blk5006_54.regs[6][18] ,
        dut.\blk5006_54.regs[6][17] ,
        dut.\blk5006_54.regs[6][16] ,
        dut.\blk5006_54.regs[6][15] ,
        dut.\blk5006_54.regs[6][14] ,
        dut.\blk5006_54.regs[6][13] ,
        dut.\blk5006_54.regs[6][12] ,
        dut.\blk5006_54.regs[6][11] ,
        dut.\blk5006_54.regs[6][10] ,
        dut.\blk5006_54.regs[6][9] ,
        dut.\blk5006_54.regs[6][8] ,
        dut.\blk5006_54.regs[6][7] ,
        dut.\blk5006_54.regs[6][6] ,
        dut.\blk5006_54.regs[6][5] ,
        dut.\blk5006_54.regs[6][4] ,
        dut.\blk5006_54.regs[6][3] ,
        dut.\blk5006_54.regs[6][2] ,
        dut.\blk5006_54.regs[6][1] ,
        dut.\blk5006_54.regs[6][0] 
    };

    wire [31:0] x7_mon;
    assign x7_mon = {
        dut.\blk5006_54.regs[7][31] ,
        dut.\blk5006_54.regs[7][30] ,
        dut.\blk5006_54.regs[7][29] ,
        dut.\blk5006_54.regs[7][28] ,
        dut.\blk5006_54.regs[7][27] ,
        dut.\blk5006_54.regs[7][26] ,
        dut.\blk5006_54.regs[7][25] ,
        dut.\blk5006_54.regs[7][24] ,
        dut.\blk5006_54.regs[7][23] ,
        dut.\blk5006_54.regs[7][22] ,
        dut.\blk5006_54.regs[7][21] ,
        dut.\blk5006_54.regs[7][20] ,
        dut.\blk5006_54.regs[7][19] ,
        dut.\blk5006_54.regs[7][18] ,
        dut.\blk5006_54.regs[7][17] ,
        dut.\blk5006_54.regs[7][16] ,
        dut.\blk5006_54.regs[7][15] ,
        dut.\blk5006_54.regs[7][14] ,
        dut.\blk5006_54.regs[7][13] ,
        dut.\blk5006_54.regs[7][12] ,
        dut.\blk5006_54.regs[7][11] ,
        dut.\blk5006_54.regs[7][10] ,
        dut.\blk5006_54.regs[7][9] ,
        dut.\blk5006_54.regs[7][8] ,
        dut.\blk5006_54.regs[7][7] ,
        dut.\blk5006_54.regs[7][6] ,
        dut.\blk5006_54.regs[7][5] ,
        dut.\blk5006_54.regs[7][4] ,
        dut.\blk5006_54.regs[7][3] ,
        dut.\blk5006_54.regs[7][2] ,
        dut.\blk5006_54.regs[7][1] ,
        dut.\blk5006_54.regs[7][0] 
    };

    wire [31:0] x28_mon;
    assign x28_mon = {
        dut.\blk5006_54.regs[28][31] ,
        dut.\blk5006_54.regs[28][30] ,
        dut.\blk5006_54.regs[28][29] ,
        dut.\blk5006_54.regs[28][28] ,
        dut.\blk5006_54.regs[28][27] ,
        dut.\blk5006_54.regs[28][26] ,
        dut.\blk5006_54.regs[28][25] ,
        dut.\blk5006_54.regs[28][24] ,
        dut.\blk5006_54.regs[28][23] ,
        dut.\blk5006_54.regs[28][22] ,
        dut.\blk5006_54.regs[28][21] ,
        dut.\blk5006_54.regs[28][20] ,
        dut.\blk5006_54.regs[28][19] ,
        dut.\blk5006_54.regs[28][18] ,
        dut.\blk5006_54.regs[28][17] ,
        dut.\blk5006_54.regs[28][16] ,
        dut.\blk5006_54.regs[28][15] ,
        dut.\blk5006_54.regs[28][14] ,
        dut.\blk5006_54.regs[28][13] ,
        dut.\blk5006_54.regs[28][12] ,
        dut.\blk5006_54.regs[28][11] ,
        dut.\blk5006_54.regs[28][10] ,
        dut.\blk5006_54.regs[28][9] ,
        dut.\blk5006_54.regs[28][8] ,
        dut.\blk5006_54.regs[28][7] ,
        dut.\blk5006_54.regs[28][6] ,
        dut.\blk5006_54.regs[28][5] ,
        dut.\blk5006_54.regs[28][4] ,
        dut.\blk5006_54.regs[28][3] ,
        dut.\blk5006_54.regs[28][2] ,
        dut.\blk5006_54.regs[28][1] ,
        dut.\blk5006_54.regs[28][0] 
    };

    wire [31:0] x8_mon;
    assign x8_mon = {
        dut.\blk5006_54.regs[8][31] ,
        dut.\blk5006_54.regs[8][30] ,
        dut.\blk5006_54.regs[8][29] ,
        dut.\blk5006_54.regs[8][28] ,
        dut.\blk5006_54.regs[8][27] ,
        dut.\blk5006_54.regs[8][26] ,
        dut.\blk5006_54.regs[8][25] ,
        dut.\blk5006_54.regs[8][24] ,
        dut.\blk5006_54.regs[8][23] ,
        dut.\blk5006_54.regs[8][22] ,
        dut.\blk5006_54.regs[8][21] ,
        dut.\blk5006_54.regs[8][20] ,
        dut.\blk5006_54.regs[8][19] ,
        dut.\blk5006_54.regs[8][18] ,
        dut.\blk5006_54.regs[8][17] ,
        dut.\blk5006_54.regs[8][16] ,
        dut.\blk5006_54.regs[8][15] ,
        dut.\blk5006_54.regs[8][14] ,
        dut.\blk5006_54.regs[8][13] ,
        dut.\blk5006_54.regs[8][12] ,
        dut.\blk5006_54.regs[8][11] ,
        dut.\blk5006_54.regs[8][10] ,
        dut.\blk5006_54.regs[8][9] ,
        dut.\blk5006_54.regs[8][8] ,
        dut.\blk5006_54.regs[8][7] ,
        dut.\blk5006_54.regs[8][6] ,
        dut.\blk5006_54.regs[8][5] ,
        dut.\blk5006_54.regs[8][4] ,
        dut.\blk5006_54.regs[8][3] ,
        dut.\blk5006_54.regs[8][2] ,
        dut.\blk5006_54.regs[8][1] ,
        dut.\blk5006_54.regs[8][0] 
    };

    wire [31:0] x30_mon;
    assign x30_mon = {
        dut.\blk5006_54.regs[30][31] ,
        dut.\blk5006_54.regs[30][30] ,
        dut.\blk5006_54.regs[30][29] ,
        dut.\blk5006_54.regs[30][28] ,
        dut.\blk5006_54.regs[30][27] ,
        dut.\blk5006_54.regs[30][26] ,
        dut.\blk5006_54.regs[30][25] ,
        dut.\blk5006_54.regs[30][24] ,
        dut.\blk5006_54.regs[30][23] ,
        dut.\blk5006_54.regs[30][22] ,
        dut.\blk5006_54.regs[30][21] ,
        dut.\blk5006_54.regs[30][20] ,
        dut.\blk5006_54.regs[30][19] ,
        dut.\blk5006_54.regs[30][18] ,
        dut.\blk5006_54.regs[30][17] ,
        dut.\blk5006_54.regs[30][16] ,
        dut.\blk5006_54.regs[30][15] ,
        dut.\blk5006_54.regs[30][14] ,
        dut.\blk5006_54.regs[30][13] ,
        dut.\blk5006_54.regs[30][12] ,
        dut.\blk5006_54.regs[30][11] ,
        dut.\blk5006_54.regs[30][10] ,
        dut.\blk5006_54.regs[30][9] ,
        dut.\blk5006_54.regs[30][8] ,
        dut.\blk5006_54.regs[30][7] ,
        dut.\blk5006_54.regs[30][6] ,
        dut.\blk5006_54.regs[30][5] ,
        dut.\blk5006_54.regs[30][4] ,
        dut.\blk5006_54.regs[30][3] ,
        dut.\blk5006_54.regs[30][2] ,
        dut.\blk5006_54.regs[30][1] ,
        dut.\blk5006_54.regs[30][0] 
    };

    wire [31:0] x31_mon;
    assign x31_mon = {
        dut.\blk5006_54.regs[31][31] ,
        dut.\blk5006_54.regs[31][30] ,
        dut.\blk5006_54.regs[31][29] ,
        dut.\blk5006_54.regs[31][28] ,
        dut.\blk5006_54.regs[31][27] ,
        dut.\blk5006_54.regs[31][26] ,
        dut.\blk5006_54.regs[31][25] ,
        dut.\blk5006_54.regs[31][24] ,
        dut.\blk5006_54.regs[31][23] ,
        dut.\blk5006_54.regs[31][22] ,
        dut.\blk5006_54.regs[31][21] ,
        dut.\blk5006_54.regs[31][20] ,
        dut.\blk5006_54.regs[31][19] ,
        dut.\blk5006_54.regs[31][18] ,
        dut.\blk5006_54.regs[31][17] ,
        dut.\blk5006_54.regs[31][16] ,
        dut.\blk5006_54.regs[31][15] ,
        dut.\blk5006_54.regs[31][14] ,
        dut.\blk5006_54.regs[31][13] ,
        dut.\blk5006_54.regs[31][12] ,
        dut.\blk5006_54.regs[31][11] ,
        dut.\blk5006_54.regs[31][10] ,
        dut.\blk5006_54.regs[31][9] ,
        dut.\blk5006_54.regs[31][8] ,
        dut.\blk5006_54.regs[31][7] ,
        dut.\blk5006_54.regs[31][6] ,
        dut.\blk5006_54.regs[31][5] ,
        dut.\blk5006_54.regs[31][4] ,
        dut.\blk5006_54.regs[31][3] ,
        dut.\blk5006_54.regs[31][2] ,
        dut.\blk5006_54.regs[31][1] ,
        dut.\blk5006_54.regs[31][0] 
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

            $fdisplay(trace_fd, "%0d,%0t,%08h,%03b,%07b,%02h,%03b,%02h,%02h,%07b,%02h,%08h,%08h,%08h,%08h,%08h,%08h,%08h,%08h,%08h,%08h,%08h,%08h",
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
                pins_io,
                x6_mon,
                x7_mon,
                x28_mon,
                x8_mon,
                x30_mon,
                x31_mon,
                ram4_mon,
                ram5_mon,
                ram6_mon,
                ram0_mon,
                ram1_mon,
                ram2_mon
            );

        end
    end

    wire [31:0] ram4_mon;
    assign ram4_mon = {
        dut.\blk4932_62.u_dmem.ram[4][31] ,
        dut.\blk4932_62.u_dmem.ram[4][30] ,
        dut.\blk4932_62.u_dmem.ram[4][29] ,
        dut.\blk4932_62.u_dmem.ram[4][28] ,
        dut.\blk4932_62.u_dmem.ram[4][27] ,
        dut.\blk4932_62.u_dmem.ram[4][26] ,
        dut.\blk4932_62.u_dmem.ram[4][25] ,
        dut.\blk4932_62.u_dmem.ram[4][24] ,
        dut.\blk4932_62.u_dmem.ram[4][23] ,
        dut.\blk4932_62.u_dmem.ram[4][22] ,
        dut.\blk4932_62.u_dmem.ram[4][21] ,
        dut.\blk4932_62.u_dmem.ram[4][20] ,
        dut.\blk4932_62.u_dmem.ram[4][19] ,
        dut.\blk4932_62.u_dmem.ram[4][18] ,
        dut.\blk4932_62.u_dmem.ram[4][17] ,
        dut.\blk4932_62.u_dmem.ram[4][16] ,
        dut.\blk4932_62.u_dmem.ram[4][15] ,
        dut.\blk4932_62.u_dmem.ram[4][14] ,
        dut.\blk4932_62.u_dmem.ram[4][13] ,
        dut.\blk4932_62.u_dmem.ram[4][12] ,
        dut.\blk4932_62.u_dmem.ram[4][11] ,
        dut.\blk4932_62.u_dmem.ram[4][10] ,
        dut.\blk4932_62.u_dmem.ram[4][9] ,
        dut.\blk4932_62.u_dmem.ram[4][8] ,
        dut.\blk4932_62.u_dmem.ram[4][7] ,
        dut.\blk4932_62.u_dmem.ram[4][6] ,
        dut.\blk4932_62.u_dmem.ram[4][5] ,
        dut.\blk4932_62.u_dmem.ram[4][4] ,
        dut.\blk4932_62.u_dmem.ram[4][3] ,
        dut.\blk4932_62.u_dmem.ram[4][2] ,
        dut.\blk4932_62.u_dmem.ram[4][1] ,
        dut.\blk4932_62.u_dmem.ram[4][0] 
    };

    wire [31:0] ram5_mon;
    assign ram5_mon = {
        dut.\blk4932_62.u_dmem.ram[5][31] ,
        dut.\blk4932_62.u_dmem.ram[5][30] ,
        dut.\blk4932_62.u_dmem.ram[5][29] ,
        dut.\blk4932_62.u_dmem.ram[5][28] ,
        dut.\blk4932_62.u_dmem.ram[5][27] ,
        dut.\blk4932_62.u_dmem.ram[5][26] ,
        dut.\blk4932_62.u_dmem.ram[5][25] ,
        dut.\blk4932_62.u_dmem.ram[5][24] ,
        dut.\blk4932_62.u_dmem.ram[5][23] ,
        dut.\blk4932_62.u_dmem.ram[5][22] ,
        dut.\blk4932_62.u_dmem.ram[5][21] ,
        dut.\blk4932_62.u_dmem.ram[5][20] ,
        dut.\blk4932_62.u_dmem.ram[5][19] ,
        dut.\blk4932_62.u_dmem.ram[5][18] ,
        dut.\blk4932_62.u_dmem.ram[5][17] ,
        dut.\blk4932_62.u_dmem.ram[5][16] ,
        dut.\blk4932_62.u_dmem.ram[5][15] ,
        dut.\blk4932_62.u_dmem.ram[5][14] ,
        dut.\blk4932_62.u_dmem.ram[5][13] ,
        dut.\blk4932_62.u_dmem.ram[5][12] ,
        dut.\blk4932_62.u_dmem.ram[5][11] ,
        dut.\blk4932_62.u_dmem.ram[5][10] ,
        dut.\blk4932_62.u_dmem.ram[5][9] ,
        dut.\blk4932_62.u_dmem.ram[5][8] ,
        dut.\blk4932_62.u_dmem.ram[5][7] ,
        dut.\blk4932_62.u_dmem.ram[5][6] ,
        dut.\blk4932_62.u_dmem.ram[5][5] ,
        dut.\blk4932_62.u_dmem.ram[5][4] ,
        dut.\blk4932_62.u_dmem.ram[5][3] ,
        dut.\blk4932_62.u_dmem.ram[5][2] ,
        dut.\blk4932_62.u_dmem.ram[5][1] ,
        dut.\blk4932_62.u_dmem.ram[5][0] 
    };

    wire [31:0] ram6_mon;
    assign ram6_mon = {
        dut.\blk4932_62.u_dmem.ram[6][31] ,
        dut.\blk4932_62.u_dmem.ram[6][30] ,
        dut.\blk4932_62.u_dmem.ram[6][29] ,
        dut.\blk4932_62.u_dmem.ram[6][28] ,
        dut.\blk4932_62.u_dmem.ram[6][27] ,
        dut.\blk4932_62.u_dmem.ram[6][26] ,
        dut.\blk4932_62.u_dmem.ram[6][25] ,
        dut.\blk4932_62.u_dmem.ram[6][24] ,
        dut.\blk4932_62.u_dmem.ram[6][23] ,
        dut.\blk4932_62.u_dmem.ram[6][22] ,
        dut.\blk4932_62.u_dmem.ram[6][21] ,
        dut.\blk4932_62.u_dmem.ram[6][20] ,
        dut.\blk4932_62.u_dmem.ram[6][19] ,
        dut.\blk4932_62.u_dmem.ram[6][18] ,
        dut.\blk4932_62.u_dmem.ram[6][17] ,
        dut.\blk4932_62.u_dmem.ram[6][16] ,
        dut.\blk4932_62.u_dmem.ram[6][15] ,
        dut.\blk4932_62.u_dmem.ram[6][14] ,
        dut.\blk4932_62.u_dmem.ram[6][13] ,
        dut.\blk4932_62.u_dmem.ram[6][12] ,
        dut.\blk4932_62.u_dmem.ram[6][11] ,
        dut.\blk4932_62.u_dmem.ram[6][10] ,
        dut.\blk4932_62.u_dmem.ram[6][9] ,
        dut.\blk4932_62.u_dmem.ram[6][8] ,
        dut.\blk4932_62.u_dmem.ram[6][7] ,
        dut.\blk4932_62.u_dmem.ram[6][6] ,
        dut.\blk4932_62.u_dmem.ram[6][5] ,
        dut.\blk4932_62.u_dmem.ram[6][4] ,
        dut.\blk4932_62.u_dmem.ram[6][3] ,
        dut.\blk4932_62.u_dmem.ram[6][2] ,
        dut.\blk4932_62.u_dmem.ram[6][1] ,
        dut.\blk4932_62.u_dmem.ram[6][0] 
    };

    wire [31:0] ram0_mon;
    assign ram0_mon = {
        dut.\blk4932_62.u_dmem.ram[0][31] ,
        dut.\blk4932_62.u_dmem.ram[0][30] ,
        dut.\blk4932_62.u_dmem.ram[0][29] ,
        dut.\blk4932_62.u_dmem.ram[0][28] ,
        dut.\blk4932_62.u_dmem.ram[0][27] ,
        dut.\blk4932_62.u_dmem.ram[0][26] ,
        dut.\blk4932_62.u_dmem.ram[0][25] ,
        dut.\blk4932_62.u_dmem.ram[0][24] ,
        dut.\blk4932_62.u_dmem.ram[0][23] ,
        dut.\blk4932_62.u_dmem.ram[0][22] ,
        dut.\blk4932_62.u_dmem.ram[0][21] ,
        dut.\blk4932_62.u_dmem.ram[0][20] ,
        dut.\blk4932_62.u_dmem.ram[0][19] ,
        dut.\blk4932_62.u_dmem.ram[0][18] ,
        dut.\blk4932_62.u_dmem.ram[0][17] ,
        dut.\blk4932_62.u_dmem.ram[0][16] ,
        dut.\blk4932_62.u_dmem.ram[0][15] ,
        dut.\blk4932_62.u_dmem.ram[0][14] ,
        dut.\blk4932_62.u_dmem.ram[0][13] ,
        dut.\blk4932_62.u_dmem.ram[0][12] ,
        dut.\blk4932_62.u_dmem.ram[0][11] ,
        dut.\blk4932_62.u_dmem.ram[0][10] ,
        dut.\blk4932_62.u_dmem.ram[0][9] ,
        dut.\blk4932_62.u_dmem.ram[0][8] ,
        dut.\blk4932_62.u_dmem.ram[0][7] ,
        dut.\blk4932_62.u_dmem.ram[0][6] ,
        dut.\blk4932_62.u_dmem.ram[0][5] ,
        dut.\blk4932_62.u_dmem.ram[0][4] ,
        dut.\blk4932_62.u_dmem.ram[0][3] ,
        dut.\blk4932_62.u_dmem.ram[0][2] ,
        dut.\blk4932_62.u_dmem.ram[0][1] ,
        dut.\blk4932_62.u_dmem.ram[0][0] 
    };

    wire [31:0] ram1_mon;
    assign ram1_mon = {
        dut.\blk4932_62.u_dmem.ram[1][31] ,
        dut.\blk4932_62.u_dmem.ram[1][30] ,
        dut.\blk4932_62.u_dmem.ram[1][29] ,
        dut.\blk4932_62.u_dmem.ram[1][28] ,
        dut.\blk4932_62.u_dmem.ram[1][27] ,
        dut.\blk4932_62.u_dmem.ram[1][26] ,
        dut.\blk4932_62.u_dmem.ram[1][25] ,
        dut.\blk4932_62.u_dmem.ram[1][24] ,
        dut.\blk4932_62.u_dmem.ram[1][23] ,
        dut.\blk4932_62.u_dmem.ram[1][22] ,
        dut.\blk4932_62.u_dmem.ram[1][21] ,
        dut.\blk4932_62.u_dmem.ram[1][20] ,
        dut.\blk4932_62.u_dmem.ram[1][19] ,
        dut.\blk4932_62.u_dmem.ram[1][18] ,
        dut.\blk4932_62.u_dmem.ram[1][17] ,
        dut.\blk4932_62.u_dmem.ram[1][16] ,
        dut.\blk4932_62.u_dmem.ram[1][15] ,
        dut.\blk4932_62.u_dmem.ram[1][14] ,
        dut.\blk4932_62.u_dmem.ram[1][13] ,
        dut.\blk4932_62.u_dmem.ram[1][12] ,
        dut.\blk4932_62.u_dmem.ram[1][11] ,
        dut.\blk4932_62.u_dmem.ram[1][10] ,
        dut.\blk4932_62.u_dmem.ram[1][9] ,
        dut.\blk4932_62.u_dmem.ram[1][8] ,
        dut.\blk4932_62.u_dmem.ram[1][7] ,
        dut.\blk4932_62.u_dmem.ram[1][6] ,
        dut.\blk4932_62.u_dmem.ram[1][5] ,
        dut.\blk4932_62.u_dmem.ram[1][4] ,
        dut.\blk4932_62.u_dmem.ram[1][3] ,
        dut.\blk4932_62.u_dmem.ram[1][2] ,
        dut.\blk4932_62.u_dmem.ram[1][1] ,
        dut.\blk4932_62.u_dmem.ram[1][0] 
    };

    wire [31:0] ram2_mon;
    assign ram2_mon = {
        dut.\blk4932_62.u_dmem.ram[2][31] ,
        dut.\blk4932_62.u_dmem.ram[2][30] ,
        dut.\blk4932_62.u_dmem.ram[2][29] ,
        dut.\blk4932_62.u_dmem.ram[2][28] ,
        dut.\blk4932_62.u_dmem.ram[2][27] ,
        dut.\blk4932_62.u_dmem.ram[2][26] ,
        dut.\blk4932_62.u_dmem.ram[2][25] ,
        dut.\blk4932_62.u_dmem.ram[2][24] ,
        dut.\blk4932_62.u_dmem.ram[2][23] ,
        dut.\blk4932_62.u_dmem.ram[2][22] ,
        dut.\blk4932_62.u_dmem.ram[2][21] ,
        dut.\blk4932_62.u_dmem.ram[2][20] ,
        dut.\blk4932_62.u_dmem.ram[2][19] ,
        dut.\blk4932_62.u_dmem.ram[2][18] ,
        dut.\blk4932_62.u_dmem.ram[2][17] ,
        dut.\blk4932_62.u_dmem.ram[2][16] ,
        dut.\blk4932_62.u_dmem.ram[2][15] ,
        dut.\blk4932_62.u_dmem.ram[2][14] ,
        dut.\blk4932_62.u_dmem.ram[2][13] ,
        dut.\blk4932_62.u_dmem.ram[2][12] ,
        dut.\blk4932_62.u_dmem.ram[2][11] ,
        dut.\blk4932_62.u_dmem.ram[2][10] ,
        dut.\blk4932_62.u_dmem.ram[2][9] ,
        dut.\blk4932_62.u_dmem.ram[2][8] ,
        dut.\blk4932_62.u_dmem.ram[2][7] ,
        dut.\blk4932_62.u_dmem.ram[2][6] ,
        dut.\blk4932_62.u_dmem.ram[2][5] ,
        dut.\blk4932_62.u_dmem.ram[2][4] ,
        dut.\blk4932_62.u_dmem.ram[2][3] ,
        dut.\blk4932_62.u_dmem.ram[2][2] ,
        dut.\blk4932_62.u_dmem.ram[2][1] ,
        dut.\blk4932_62.u_dmem.ram[2][0] 
    };

    integer trace_fd;
    integer cycle_count;

    // Clock de 100 MHz
    always #5 clk_i = ~clk_i;

    initial begin
        #1;
            $display("UDP ram[1][0] Q interno = %b",
                dut._48415_.base.Q);
        
        $dumpfile("gls_partial.vcd");
        $dumpvars(0, tb_top);

                cycle_count = 0;

        trace_fd = $fopen("gls_trace_partial.csv", "w");

        if (trace_fd == 0) begin
            $display("ERRO: nao foi possivel criar gls_trace.csv");
            $finish;
        end

        $fdisplay(trace_fd,
            "ciclo,tempo_ps,pc,state,opcode,rd,funct3,rs1,rs2,funct7,gpio,x6,x7,x28,x8,x30,x31,ram4,ram5,ram6,ram0,ram1,ram2");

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
