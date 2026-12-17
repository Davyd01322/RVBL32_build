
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

        // Amostra 4 ns apos a borda: margem para propagacao combinacional SDF.
        // O proximo flanco de descida ocorre em 5 ns.
        #4;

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

            // Espelha cada linha do CSV no terminal para acompanhamento ao vivo.
            $display("[TRACE] ciclo=%0d t=%0t PC=%08h state=%03b opcode=%07b rd=x%0d f3=%03b rs1=x%0d rs2=x%0d f7=%07b GPIO=%02h x6=%08h x7=%08h x28=%08h x8=%08h x30=%08h x31=%08h RAM4=%08h RAM5=%08h RAM6=%08h RAM0=%08h RAM1=%08h RAM2=%08h",
                cycle_count, $time, pc, state, opcode, rd, funct3, rs1, rs2,
                funct7, pins_io, x6_mon, x7_mon, x28_mon, x8_mon,
                x30_mon, x31_mon, ram4_mon, ram5_mon, ram6_mon,
                ram0_mon, ram1_mon, ram2_mon);

            // Contagem de classes de instrucoes no estagio de decodificacao.
            if (state === 3'b001) begin
                if (opcode === 7'b1100011) begin
                    branch_count = branch_count + 1;
                    case (funct3)
                        3'b000: beq_count  = beq_count  + 1;
                        3'b001: bne_count  = bne_count  + 1;
                        3'b100: blt_count  = blt_count  + 1;
                        3'b101: bge_count  = bge_count  + 1;
                        3'b110: bltu_count = bltu_count + 1;
                        3'b111: bgeu_count = bgeu_count + 1;
                        default: $display("[AVISO] funct3 de branch invalido: %03b", funct3);
                    endcase
                end
                if (opcode === 7'b1101111) jal_count = jal_count + 1;
                if (opcode === 7'b1100111) jalr_count = jalr_count + 1;
                if (opcode === 7'b0000011) load_count = load_count + 1;
                if (opcode === 7'b0100011) store_count = store_count + 1;
            end

            if (x30_mon === 32'h004001FC) seen_jal_link = 1'b1;
            if (x31_mon === 32'h00400210) seen_jalr_target = 1'b1;
            if (x30_mon === 32'hFFFFAABB) seen_lh = 1'b1;
            if (x30_mon === 32'h0000AABB) seen_lhu = 1'b1;
            if (x30_mon === 32'hFFFFFFCC) seen_lb = 1'b1;
            if (x30_mon === 32'h000000CC) seen_lbu = 1'b1;
            if (pc === 32'h004003EC) seen_final_loop = 1'b1;

            // Registra a primeira observacao de cada resultado esperado da RAM.
            if (ram0_mon === 32'h12345678) seen_ram0_sw = 1'b1;
            if (ram1_mon[15:0] === 16'hAABB) seen_ram1_sh = 1'b1;
            if (ram2_mon[7:0] === 8'hCC) seen_ram2_sb = 1'b1;
            if (ram4_mon === 32'h11111111) seen_ram4_sw = 1'b1;
            if (ram5_mon === 32'h22222222) seen_ram5_sw = 1'b1;
            if (ram6_mon === 32'h33333333) seen_ram6_sw = 1'b1;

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
    integer pass_count;
    integer fail_count;
    integer branch_count;
    integer beq_count;
    integer bne_count;
    integer blt_count;
    integer bge_count;
    integer bltu_count;
    integer bgeu_count;
    integer jal_count;
    integer jalr_count;
    integer load_count;
    integer store_count;
    reg seen_jal_link;
    reg seen_jalr_target;
    reg seen_lh;
    reg seen_lhu;
    reg seen_lb;
    reg seen_lbu;
    reg seen_final_loop;
    reg seen_ram0_sw;
    reg seen_ram1_sh;
    reg seen_ram2_sb;
    reg seen_ram4_sw;
    reg seen_ram5_sw;
    reg seen_ram6_sw;

    // Observacao temporal do caminho externo rx_i -> tx_o.
    // O tempo medido e informativo; nao e um limite de timing sign-off.
    realtime rx_edge_time;
    realtime tx_observed_delay;
    integer tx_timing_events;

    always @(rx_i) begin
        if (rst_i === 1'b0)
            rx_edge_time = $realtime;
    end

    always @(tx_o) begin
        if (rst_i === 1'b0) begin
            #0;
            if ((tx_o === rx_i) && (rx_edge_time >= 0.0)) begin
                tx_observed_delay = $realtime - rx_edge_time;
                tx_timing_events = tx_timing_events + 1;
                $display("[TIMING] rx_i -> tx_o: atraso observado = %0.3f ns (t=%0.3f ns)",
                         tx_observed_delay, $realtime);
            end
        end
    end

    // Clock de 100 MHz
    always #5 clk_i = ~clk_i;

    initial begin

        $dumpfile("gls_timed_final.vcd");
        $dumpvars(0, tb_top);

        // Anotacao SDF da netlist fisica.
        // Execute a simulacao a partir de verificacao_gls/teste_final_sdf.
        $display("[SDF] Solicitando anotacao: ../../results/final/sdf/top.sdf");
        $sdf_annotate("../../results/final/sdf/top.sdf", dut);

                cycle_count = 0;
        rx_edge_time = -1.0;
        tx_observed_delay = 0.0;
        tx_timing_events = 0;
        pass_count = 0;
        fail_count = 0;
        branch_count = 0;
        beq_count = 0;
        bne_count = 0;
        blt_count = 0;
        bge_count = 0;
        bltu_count = 0;
        bgeu_count = 0;
        jal_count = 0;
        jalr_count = 0;
        load_count = 0;
        store_count = 0;
        seen_jal_link = 0;
        seen_jalr_target = 0;
        seen_lh = 0;
        seen_lhu = 0;
        seen_lb = 0;
        seen_lbu = 0;
        seen_final_loop = 0;
        seen_ram0_sw = 1'b0;
        seen_ram1_sh = 1'b0;
        seen_ram2_sb = 1'b0;
        seen_ram4_sw = 1'b0;
        seen_ram5_sw = 1'b0;
        seen_ram6_sw = 1'b0;

        trace_fd = $fopen("gls_timed_trace.csv", "w");

        if (trace_fd == 0) begin
            $display("ERRO: nao foi possivel criar gls_timed_trace.csv");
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
        $display("INICIO DA SIMULACAO GLS TEMPORIZADO");
        $display("--------------------------------");

        // Mantém reset ativo
        #100;
        rst_i = 0;

        $display("[%0t ns] Reset desativado", $time);

        // Teste da conexão rx_i -> tx_o
        #20;
        rx_i = 1;
        #10;

        if (tx_o !== 1'b1) begin
            fail_count = fail_count + 1;
            $display("[FAIL] tx_o nao acompanhou rx_i = 1");
        end else begin
            pass_count = pass_count + 1;
            $display("[PASS] tx_o acompanhou rx_i = 1");
        end

        rx_i = 0;
        #10;

        if (tx_o !== 1'b0) begin
            fail_count = fail_count + 1;
            $display("[FAIL] tx_o nao acompanhou rx_i = 0");
        end else begin
            pass_count = pass_count + 1;
            $display("[PASS] tx_o acompanhou rx_i = 0");
        end

        // Teste da entrada externa dos GPIOs
        ext_drive = 8'hA5;
        ext_oe = 8'hFF;
        #20;

        if (pins_io !== 8'hA5) begin
            fail_count = fail_count + 1;
            $display("[FAIL] leitura externa dos GPIOs: esperado=A5 observado=%02h", pins_io);
        end else begin
            pass_count = pass_count + 1;
            $display("[PASS] barramento GPIO recebeu 0xA5");
        end

        ext_oe = 8'h00;

        // Permite execução do programa incorporado na ROM
        #100000;

        $display("--------------------------------");
        $display("RESUMO DO GLS TEMPORIZADO COM SDF");
        $display("Checks imediatos acumulados antes das verificacoes finais: PASS=%0d FAIL=%0d", pass_count, fail_count);
        $display("Instrucoes observadas em state=001: branches=%0d JAL=%0d JALR=%0d LOAD=%0d STORE=%0d",
                 branch_count, jal_count, jalr_count, load_count, store_count);
        $display("Branches por tipo: BEQ=%0d BNE=%0d BLT=%0d BGE=%0d BLTU=%0d BGEU=%0d",
                 beq_count, bne_count, blt_count, bge_count, bltu_count, bgeu_count);

        if (seen_jal_link) begin pass_count = pass_count + 1; $display("[PASS] x30 recebeu link de JAL: 004001FC"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] link de JAL nao observado em x30"); end
        if (seen_jalr_target) begin pass_count = pass_count + 1; $display("[PASS] x31 conteve destino de JALR: 00400210"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] destino de JALR nao observado em x31"); end
        if (seen_lh) begin pass_count = pass_count + 1; $display("[PASS] resultado LH observado: FFFFAABB"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] resultado LH nao observado"); end
        if (seen_lhu) begin pass_count = pass_count + 1; $display("[PASS] resultado LHU observado: 0000AABB"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] resultado LHU nao observado"); end
        if (seen_lb) begin pass_count = pass_count + 1; $display("[PASS] resultado LB observado: FFFFFFCC"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] resultado LB nao observado"); end
        if (seen_lbu) begin pass_count = pass_count + 1; $display("[PASS] resultado LBU observado: 000000CC"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] resultado LBU nao observado"); end
        if (seen_final_loop) begin pass_count = pass_count + 1; $display("[PASS] PC alcancou o loop final: 004003EC"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] PC nao alcancou o loop final"); end
        if (seen_ram0_sw) begin pass_count = pass_count + 1; $display("[PASS] SW: RAM[0]=12345678"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SW: RAM[0]=12345678 nao observado"); end
        if (seen_ram1_sh) begin pass_count = pass_count + 1; $display("[PASS] SH: RAM[1][15:0]=AABB"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SH: RAM[1][15:0]=AABB nao observado"); end
        if (seen_ram2_sb) begin pass_count = pass_count + 1; $display("[PASS] SB: RAM[2][7:0]=CC"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SB: RAM[2][7:0]=CC nao observado"); end
        if (seen_ram4_sw) begin pass_count = pass_count + 1; $display("[PASS] SW: RAM[4]=11111111"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SW: RAM[4]=11111111 nao observado"); end
        if (seen_ram5_sw) begin pass_count = pass_count + 1; $display("[PASS] SW: RAM[5]=22222222"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SW: RAM[5]=22222222 nao observado"); end
        if (seen_ram6_sw) begin pass_count = pass_count + 1; $display("[PASS] SW: RAM[6]=33333333"); end
        else begin fail_count = fail_count + 1; $display("[FAIL] SW: RAM[6]=33333333 nao observado"); end

        $display("EVENTOS TEMPORAIS rx_i->tx_o OBSERVADOS=%0d",
                 tx_timing_events);
        $display("RESULTADO FINAL: PASS=%0d FAIL=%0d", pass_count, fail_count);
        if (fail_count == 0) $display("STATUS: TODOS OS CHECKS IMPLEMENTADOS PASSARAM");
        else $display("STATUS: EXISTEM CHECKS REPROVADOS");
        $display("NOTA: preservacao dos bytes nao selecionados em SH/SB NAO e testada; RAM inicia em X.");
        $display("FIM DA SIMULACAO GLS TEMPORIZADO");
        $display("--------------------------------");

        $fclose(trace_fd);
        $finish;
    end

endmodule
