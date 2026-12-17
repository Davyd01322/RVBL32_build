#! /usr/bin/vvp
:ivl_version "12.0 (stable)";
:ivl_delay_selection "TYPICAL";
:vpi_time_precision - 12;
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/system.vpi";
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/vhdl_sys.vpi";
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/vhdl_textio.vpi";
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/v2005_math.vpi";
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/va_math.vpi";
:vpi_module "/usr/lib/x86_64-linux-gnu/ivl/v2009.vpi";
S_0x5ff10d276ae0 .scope package, "$unit" "$unit" 2 1;
 .timescale 0 0;
S_0x5ff10d276c70 .scope module, "tb_mux2" "tb_mux2" 3 3;
 .timescale -9 -12;
v0x5ff10d28e8e0_0 .var "A0", 0 0;
v0x5ff10d28e980_0 .var "A1", 0 0;
v0x5ff10d28ea90_0 .var "S", 0 0;
L_0x5ff10d28f080 .functor BUFT 1, C8<770>, C4<0>, C4<0>, C4<0>;
v0x5ff10d28eb80_0 .net8 "VGND", 0 0, L_0x5ff10d28f080;  1 drivers, strength-aware
L_0x5ff10d28f0f0 .functor BUFT 1, C8<770>, C4<0>, C4<0>, C4<0>;
v0x5ff10d28ec70_0 .net8 "VNB", 0 0, L_0x5ff10d28f0f0;  1 drivers, strength-aware
L_0x5ff10d28f180 .functor BUFT 1, C8<771>, C4<0>, C4<0>, C4<0>;
v0x5ff10d28edb0_0 .net8 "VPB", 0 0, L_0x5ff10d28f180;  1 drivers, strength-aware
L_0x5ff10d28f210 .functor BUFT 1, C8<771>, C4<0>, C4<0>, C4<0>;
v0x5ff10d28eea0_0 .net8 "VPWR", 0 0, L_0x5ff10d28f210;  1 drivers, strength-aware
v0x5ff10d28ef90_0 .net "X", 0 0, L_0x5ff10d29f5e0;  1 drivers
S_0x5ff10d278b60 .scope module, "dut" "sky130_fd_sc_hd__mux2_1" 3 13, 4 39 1, S_0x5ff10d276c70;
 .timescale -9 -12;
    .port_info 0 /OUTPUT 1 "X";
    .port_info 1 /INPUT 1 "A0";
    .port_info 2 /INPUT 1 "A1";
    .port_info 3 /INPUT 1 "S";
    .port_info 4 /INPUT 1 "VPWR";
    .port_info 5 /INPUT 1 "VGND";
    .port_info 6 /INPUT 1 "VPB";
    .port_info 7 /INPUT 1 "VNB";
v0x5ff10d28e250_0 .net "A0", 0 0, v0x5ff10d28e8e0_0;  1 drivers
v0x5ff10d28e310_0 .net "A1", 0 0, v0x5ff10d28e980_0;  1 drivers
v0x5ff10d28e3b0_0 .net "S", 0 0, v0x5ff10d28ea90_0;  1 drivers
v0x5ff10d28e4b0_0 .net8 "VGND", 0 0, L_0x5ff10d28f080;  alias, 1 drivers, strength-aware
v0x5ff10d28e580_0 .net8 "VNB", 0 0, L_0x5ff10d28f0f0;  alias, 1 drivers, strength-aware
v0x5ff10d28e620_0 .net8 "VPB", 0 0, L_0x5ff10d28f180;  alias, 1 drivers, strength-aware
v0x5ff10d28e6f0_0 .net8 "VPWR", 0 0, L_0x5ff10d28f210;  alias, 1 drivers, strength-aware
v0x5ff10d28e7c0_0 .net "X", 0 0, L_0x5ff10d29f5e0;  alias, 1 drivers
S_0x5ff10d278dc0 .scope module, "base" "sky130_fd_sc_hd__mux2" 4 58, 5 37 1, S_0x5ff10d278b60;
 .timescale -9 -12;
    .port_info 0 /OUTPUT 1 "X";
    .port_info 1 /INPUT 1 "A0";
    .port_info 2 /INPUT 1 "A1";
    .port_info 3 /INPUT 1 "S";
    .port_info 4 /INPUT 1 "VPWR";
    .port_info 5 /INPUT 1 "VGND";
    .port_info 6 /INPUT 1 "VPB";
    .port_info 7 /INPUT 1 "VNB";
UDP_sky130_fd_sc_hd__udp_mux_2to1 .udp/comb "sky130_fd_sc_hd__udp_mux_2to1", 3
 ,"00?0"
 ,"11?1"
 ,"0?00"
 ,"1?01"
 ,"?010"
 ,"?111";
L_0x5ff10d28f2a0 .udp UDP_sky130_fd_sc_hd__udp_mux_2to1, v0x5ff10d28e8e0_0, v0x5ff10d28e980_0, v0x5ff10d28ea90_0;
UDP_sky130_fd_sc_hd__udp_pwrgood_pp$PG .udp/comb "sky130_fd_sc_hd__udp_pwrgood_pp$PG", 3
 ,"0100"
 ,"1101"
 ,"x10x"
 ,"?00x"
 ,"?11x"
 ,"?x0x"
 ,"?1xx";
L_0x5ff10d29f320 .udp UDP_sky130_fd_sc_hd__udp_pwrgood_pp$PG, L_0x5ff10d28f2a0, L_0x5ff10d28f210, L_0x5ff10d28f080;
L_0x5ff10d29f5e0 .functor BUF 1, L_0x5ff10d29f320, C4<0>, C4<0>, C4<0>;
v0x5ff10d2748e0_0 .net "A0", 0 0, v0x5ff10d28e8e0_0;  alias, 1 drivers
v0x5ff10d28da60_0 .net "A1", 0 0, v0x5ff10d28e980_0;  alias, 1 drivers
v0x5ff10d28db20_0 .net "S", 0 0, v0x5ff10d28ea90_0;  alias, 1 drivers
v0x5ff10d28dbc0_0 .net8 "VGND", 0 0, L_0x5ff10d28f080;  alias, 1 drivers, strength-aware
v0x5ff10d28dc80_0 .net8 "VNB", 0 0, L_0x5ff10d28f0f0;  alias, 1 drivers, strength-aware
v0x5ff10d28dd90_0 .net8 "VPB", 0 0, L_0x5ff10d28f180;  alias, 1 drivers, strength-aware
v0x5ff10d28de50_0 .net8 "VPWR", 0 0, L_0x5ff10d28f210;  alias, 1 drivers, strength-aware
v0x5ff10d28df10_0 .net "X", 0 0, L_0x5ff10d29f5e0;  alias, 1 drivers
v0x5ff10d28dfd0_0 .net "mux_2to10_out_X", 0 0, L_0x5ff10d28f2a0;  1 drivers
v0x5ff10d28e090_0 .net "pwrgood_pp0_out_X", 0 0, L_0x5ff10d29f320;  1 drivers
    .scope S_0x5ff10d276c70;
T_0 ;
    %pushi/vec4 0, 0, 1;
    %store/vec4 v0x5ff10d28e8e0_0, 0, 1;
    %pushi/vec4 1, 0, 1;
    %store/vec4 v0x5ff10d28e980_0, 0, 1;
    %pushi/vec4 0, 0, 1;
    %store/vec4 v0x5ff10d28ea90_0, 0, 1;
    %delay 10000, 0;
    %vpi_call/w 3 27 "$display", "S=0, X=%b (esperado 0)", v0x5ff10d28ef90_0 {0 0 0};
    %pushi/vec4 1, 0, 1;
    %store/vec4 v0x5ff10d28ea90_0, 0, 1;
    %delay 10000, 0;
    %vpi_call/w 3 31 "$display", "S=1, X=%b (esperado 1)", v0x5ff10d28ef90_0 {0 0 0};
    %pushi/vec4 1, 0, 1;
    %store/vec4 v0x5ff10d28e8e0_0, 0, 1;
    %pushi/vec4 0, 0, 1;
    %store/vec4 v0x5ff10d28e980_0, 0, 1;
    %delay 10000, 0;
    %vpi_call/w 3 35 "$display", "S=1, X=%b (esperado 0)", v0x5ff10d28ef90_0 {0 0 0};
    %vpi_call/w 3 37 "$finish" {0 0 0};
    %end;
    .thread T_0;
# The file index is used to find the file name in the following table.
:file_names 6;
    "N/A";
    "<interactive>";
    "-";
    "tb_mux2_gls.v";
    "/home/davydpinheiro/sky130_fd_sc_hd/cells/mux2/sky130_fd_sc_hd__mux2_1.v";
    "/home/davydpinheiro/sky130_fd_sc_hd/cells/mux2/sky130_fd_sc_hd__mux2.functional.pp.v";
