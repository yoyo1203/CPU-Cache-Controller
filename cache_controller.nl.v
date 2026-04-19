module cache_controller (clk,
    hit,
    req_ready,
    req_valid,
    resp_ready,
    resp_valid,
    rst_n,
    latency_cycles,
    req_addr);
 input clk;
 output hit;
 output req_ready;
 input req_valid;
 input resp_ready;
 output resp_valid;
 input rst_n;
 output [3:0] latency_cycles;
 input [7:0] req_addr;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire busy;
 wire clknet_0_clk;
 wire \lru_bit[0] ;
 wire \lru_bit[1] ;
 wire \lru_bit[2] ;
 wire \lru_bit[3] ;
 wire \miss_countdown[0] ;
 wire \miss_countdown[1] ;
 wire \miss_countdown[2] ;
 wire \miss_countdown[3] ;
 wire pend_choose_way1;
 wire \pend_idx[0] ;
 wire \pend_idx[1] ;
 wire \pend_tag[0] ;
 wire \pend_tag[1] ;
 wire \pend_tag[2] ;
 wire \pend_tag[3] ;
 wire \tag_way0[0][0] ;
 wire \tag_way0[0][1] ;
 wire \tag_way0[0][2] ;
 wire \tag_way0[0][3] ;
 wire \tag_way0[1][0] ;
 wire \tag_way0[1][1] ;
 wire \tag_way0[1][2] ;
 wire \tag_way0[1][3] ;
 wire \tag_way0[2][0] ;
 wire \tag_way0[2][1] ;
 wire \tag_way0[2][2] ;
 wire \tag_way0[2][3] ;
 wire \tag_way0[3][0] ;
 wire \tag_way0[3][1] ;
 wire \tag_way0[3][2] ;
 wire \tag_way0[3][3] ;
 wire \tag_way1[0][0] ;
 wire \tag_way1[0][1] ;
 wire \tag_way1[0][2] ;
 wire \tag_way1[0][3] ;
 wire \tag_way1[1][0] ;
 wire \tag_way1[1][1] ;
 wire \tag_way1[1][2] ;
 wire \tag_way1[1][3] ;
 wire \tag_way1[2][0] ;
 wire \tag_way1[2][1] ;
 wire \tag_way1[2][2] ;
 wire \tag_way1[2][3] ;
 wire \tag_way1[3][0] ;
 wire \tag_way1[3][1] ;
 wire \tag_way1[3][2] ;
 wire \tag_way1[3][3] ;
 wire \valid_way0[0] ;
 wire \valid_way0[1] ;
 wire \valid_way0[2] ;
 wire \valid_way0[3] ;
 wire \valid_way1[0] ;
 wire \valid_way1[1] ;
 wire \valid_way1[2] ;
 wire \valid_way1[3] ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;

 sky130_fd_sc_hd__and2b_1 _183_ (.A_N(net8),
    .B(net15),
    .X(_059_));
 sky130_fd_sc_hd__nor2_1 _184_ (.A(busy),
    .B(_059_),
    .Y(net14));
 sky130_fd_sc_hd__and2_2 _185_ (.A(net7),
    .B(net14),
    .X(_060_));
 sky130_fd_sc_hd__mux4_1 _186_ (.A0(\tag_way0[0][3] ),
    .A1(\tag_way0[1][3] ),
    .A2(\tag_way0[2][3] ),
    .A3(\tag_way0[3][3] ),
    .S0(net1),
    .S1(net2),
    .X(_061_));
 sky130_fd_sc_hd__inv_2 _187_ (.A(_061_),
    .Y(_062_));
 sky130_fd_sc_hd__nor2_1 _188_ (.A(net6),
    .B(_062_),
    .Y(_063_));
 sky130_fd_sc_hd__buf_4 _189_ (.A(net1),
    .X(_064_));
 sky130_fd_sc_hd__clkbuf_4 _190_ (.A(net2),
    .X(_065_));
 sky130_fd_sc_hd__mux4_1 _191_ (.A0(\tag_way0[0][1] ),
    .A1(\tag_way0[1][1] ),
    .A2(\tag_way0[2][1] ),
    .A3(\tag_way0[3][1] ),
    .S0(_064_),
    .S1(_065_),
    .X(_066_));
 sky130_fd_sc_hd__inv_2 _192_ (.A(net4),
    .Y(_067_));
 sky130_fd_sc_hd__a22o_1 _193_ (.A1(net6),
    .A2(_062_),
    .B1(_066_),
    .B2(_067_),
    .X(_068_));
 sky130_fd_sc_hd__mux4_1 _194_ (.A0(\tag_way0[0][0] ),
    .A1(\tag_way0[1][0] ),
    .A2(\tag_way0[2][0] ),
    .A3(\tag_way0[3][0] ),
    .S0(net1),
    .S1(_065_),
    .X(_069_));
 sky130_fd_sc_hd__xnor2_1 _195_ (.A(net3),
    .B(_069_),
    .Y(_070_));
 sky130_fd_sc_hd__mux4_1 _196_ (.A0(\valid_way0[0] ),
    .A1(\valid_way0[2] ),
    .A2(\valid_way0[1] ),
    .A3(\valid_way0[3] ),
    .S0(_065_),
    .S1(_064_),
    .X(_071_));
 sky130_fd_sc_hd__mux4_1 _197_ (.A0(\tag_way0[0][2] ),
    .A1(\tag_way0[1][2] ),
    .A2(\tag_way0[2][2] ),
    .A3(\tag_way0[3][2] ),
    .S0(_064_),
    .S1(_065_),
    .X(_072_));
 sky130_fd_sc_hd__xnor2_1 _198_ (.A(net5),
    .B(_072_),
    .Y(_073_));
 sky130_fd_sc_hd__o2111a_1 _199_ (.A1(_067_),
    .A2(_066_),
    .B1(_070_),
    .C1(_071_),
    .D1(_073_),
    .X(_074_));
 sky130_fd_sc_hd__or3b_2 _200_ (.A(_063_),
    .B(_068_),
    .C_N(_074_),
    .X(_075_));
 sky130_fd_sc_hd__mux4_1 _201_ (.A0(\tag_way1[0][1] ),
    .A1(\tag_way1[1][1] ),
    .A2(\tag_way1[2][1] ),
    .A3(\tag_way1[3][1] ),
    .S0(_064_),
    .S1(_065_),
    .X(_076_));
 sky130_fd_sc_hd__and2_1 _202_ (.A(_067_),
    .B(_076_),
    .X(_077_));
 sky130_fd_sc_hd__nor2_1 _203_ (.A(_067_),
    .B(_076_),
    .Y(_078_));
 sky130_fd_sc_hd__mux4_1 _204_ (.A0(\tag_way1[0][3] ),
    .A1(\tag_way1[1][3] ),
    .A2(\tag_way1[2][3] ),
    .A3(\tag_way1[3][3] ),
    .S0(net1),
    .S1(net2),
    .X(_079_));
 sky130_fd_sc_hd__xor2_1 _205_ (.A(net6),
    .B(_079_),
    .X(_080_));
 sky130_fd_sc_hd__mux4_1 _206_ (.A0(\tag_way1[0][0] ),
    .A1(\tag_way1[1][0] ),
    .A2(\tag_way1[2][0] ),
    .A3(\tag_way1[3][0] ),
    .S0(net1),
    .S1(net2),
    .X(_081_));
 sky130_fd_sc_hd__xor2_1 _207_ (.A(net3),
    .B(_081_),
    .X(_082_));
 sky130_fd_sc_hd__mux4_1 _208_ (.A0(\valid_way1[0] ),
    .A1(\valid_way1[2] ),
    .A2(\valid_way1[1] ),
    .A3(\valid_way1[3] ),
    .S0(net2),
    .S1(_064_),
    .X(_083_));
 sky130_fd_sc_hd__or3b_1 _209_ (.A(_080_),
    .B(_082_),
    .C_N(_083_),
    .X(_084_));
 sky130_fd_sc_hd__mux4_1 _210_ (.A0(\tag_way1[0][2] ),
    .A1(\tag_way1[1][2] ),
    .A2(\tag_way1[2][2] ),
    .A3(\tag_way1[3][2] ),
    .S0(_064_),
    .S1(_065_),
    .X(_085_));
 sky130_fd_sc_hd__xnor2_1 _211_ (.A(net5),
    .B(_085_),
    .Y(_086_));
 sky130_fd_sc_hd__or4b_4 _212_ (.A(_077_),
    .B(_078_),
    .C(_084_),
    .D_N(_086_),
    .X(_087_));
 sky130_fd_sc_hd__and3_1 _213_ (.A(_060_),
    .B(_075_),
    .C(_087_),
    .X(_088_));
 sky130_fd_sc_hd__buf_4 _214_ (.A(_088_),
    .X(_089_));
 sky130_fd_sc_hd__inv_2 _215_ (.A(busy),
    .Y(_090_));
 sky130_fd_sc_hd__inv_2 _216_ (.A(net41),
    .Y(_091_));
 sky130_fd_sc_hd__nor3_1 _217_ (.A(\miss_countdown[0] ),
    .B(\miss_countdown[1] ),
    .C(\miss_countdown[2] ),
    .Y(_092_));
 sky130_fd_sc_hd__nand2_1 _218_ (.A(_091_),
    .B(_092_),
    .Y(_093_));
 sky130_fd_sc_hd__or3_1 _219_ (.A(_090_),
    .B(net15),
    .C(_093_),
    .X(_094_));
 sky130_fd_sc_hd__buf_2 _220_ (.A(_094_),
    .X(_095_));
 sky130_fd_sc_hd__o21a_1 _221_ (.A1(busy),
    .A2(_089_),
    .B1(_095_),
    .X(_000_));
 sky130_fd_sc_hd__nor3_2 _222_ (.A(_090_),
    .B(net15),
    .C(_093_),
    .Y(_096_));
 sky130_fd_sc_hd__clkbuf_4 _223_ (.A(_096_),
    .X(_097_));
 sky130_fd_sc_hd__nand2_1 _224_ (.A(net7),
    .B(net14),
    .Y(_098_));
 sky130_fd_sc_hd__a21o_1 _225_ (.A1(_075_),
    .A2(_087_),
    .B1(_098_),
    .X(_099_));
 sky130_fd_sc_hd__or3b_1 _226_ (.A(_059_),
    .B(_097_),
    .C_N(_099_),
    .X(_100_));
 sky130_fd_sc_hd__clkbuf_1 _227_ (.A(_100_),
    .X(_001_));
 sky130_fd_sc_hd__nor3b_1 _228_ (.A(_063_),
    .B(_068_),
    .C_N(_074_),
    .Y(_101_));
 sky130_fd_sc_hd__inv_2 _229_ (.A(pend_choose_way1),
    .Y(_102_));
 sky130_fd_sc_hd__and2_1 _230_ (.A(\pend_idx[0] ),
    .B(\pend_idx[1] ),
    .X(_103_));
 sky130_fd_sc_hd__nor2_4 _231_ (.A(\pend_idx[0] ),
    .B(\pend_idx[1] ),
    .Y(_104_));
 sky130_fd_sc_hd__nor2b_2 _232_ (.A(\pend_idx[1] ),
    .B_N(\pend_idx[0] ),
    .Y(_105_));
 sky130_fd_sc_hd__nor2b_2 _233_ (.A(\pend_idx[0] ),
    .B_N(\pend_idx[1] ),
    .Y(_106_));
 sky130_fd_sc_hd__a22o_1 _234_ (.A1(\valid_way1[1] ),
    .A2(_105_),
    .B1(_106_),
    .B2(\valid_way1[2] ),
    .X(_107_));
 sky130_fd_sc_hd__a211o_1 _235_ (.A1(\valid_way1[3] ),
    .A2(_103_),
    .B1(_104_),
    .C1(_107_),
    .X(_108_));
 sky130_fd_sc_hd__o311a_1 _236_ (.A1(\pend_idx[0] ),
    .A2(\pend_idx[1] ),
    .A3(\valid_way1[0] ),
    .B1(_102_),
    .C1(_108_),
    .X(_109_));
 sky130_fd_sc_hd__and3_1 _237_ (.A(\pend_idx[0] ),
    .B(\pend_idx[1] ),
    .C(\valid_way0[3] ),
    .X(_110_));
 sky130_fd_sc_hd__a221o_1 _238_ (.A1(\valid_way0[1] ),
    .A2(_105_),
    .B1(_106_),
    .B2(\valid_way0[2] ),
    .C1(_110_),
    .X(_111_));
 sky130_fd_sc_hd__a21oi_2 _239_ (.A1(\valid_way0[0] ),
    .A2(_104_),
    .B1(_111_),
    .Y(_112_));
 sky130_fd_sc_hd__or2_1 _240_ (.A(_109_),
    .B(_112_),
    .X(_113_));
 sky130_fd_sc_hd__buf_2 _241_ (.A(_113_),
    .X(_114_));
 sky130_fd_sc_hd__mux2_1 _242_ (.A0(_101_),
    .A1(_114_),
    .S(busy),
    .X(_115_));
 sky130_fd_sc_hd__and2_1 _243_ (.A(_064_),
    .B(_065_),
    .X(_116_));
 sky130_fd_sc_hd__nor2_1 _244_ (.A(_096_),
    .B(_060_),
    .Y(_117_));
 sky130_fd_sc_hd__a31oi_4 _245_ (.A1(_060_),
    .A2(_075_),
    .A3(_087_),
    .B1(_117_),
    .Y(_118_));
 sky130_fd_sc_hd__o221ai_2 _246_ (.A1(_098_),
    .A2(_116_),
    .B1(_103_),
    .B2(_095_),
    .C1(_118_),
    .Y(_119_));
 sky130_fd_sc_hd__mux2_1 _247_ (.A0(_115_),
    .A1(net68),
    .S(_119_),
    .X(_120_));
 sky130_fd_sc_hd__clkbuf_1 _248_ (.A(_120_),
    .X(_002_));
 sky130_fd_sc_hd__o21a_1 _249_ (.A1(net73),
    .A2(_118_),
    .B1(_095_),
    .X(_003_));
 sky130_fd_sc_hd__inv_2 _250_ (.A(net49),
    .Y(_121_));
 sky130_fd_sc_hd__o21ai_1 _251_ (.A1(_121_),
    .A2(_118_),
    .B1(_095_),
    .Y(_004_));
 sky130_fd_sc_hd__and3_1 _252_ (.A(\pend_tag[0] ),
    .B(_097_),
    .C(_104_),
    .X(_122_));
 sky130_fd_sc_hd__and2_1 _253_ (.A(_096_),
    .B(_104_),
    .X(_123_));
 sky130_fd_sc_hd__nand2_1 _254_ (.A(_114_),
    .B(_123_),
    .Y(_124_));
 sky130_fd_sc_hd__a22o_1 _255_ (.A1(_114_),
    .A2(_122_),
    .B1(_124_),
    .B2(net43),
    .X(_005_));
 sky130_fd_sc_hd__and3_1 _256_ (.A(\pend_tag[1] ),
    .B(_097_),
    .C(_104_),
    .X(_125_));
 sky130_fd_sc_hd__a22o_1 _257_ (.A1(net40),
    .A2(_124_),
    .B1(_125_),
    .B2(_114_),
    .X(_006_));
 sky130_fd_sc_hd__and3_1 _258_ (.A(\pend_tag[2] ),
    .B(_097_),
    .C(_104_),
    .X(_126_));
 sky130_fd_sc_hd__a22o_1 _259_ (.A1(net39),
    .A2(_124_),
    .B1(_126_),
    .B2(_114_),
    .X(_007_));
 sky130_fd_sc_hd__and3_1 _260_ (.A(\pend_tag[3] ),
    .B(_097_),
    .C(_104_),
    .X(_127_));
 sky130_fd_sc_hd__a22o_1 _261_ (.A1(net35),
    .A2(_124_),
    .B1(_127_),
    .B2(_114_),
    .X(_008_));
 sky130_fd_sc_hd__mux2_1 _262_ (.A0(\pend_idx[0] ),
    .A1(_064_),
    .S(_089_),
    .X(_128_));
 sky130_fd_sc_hd__clkbuf_1 _263_ (.A(_128_),
    .X(_009_));
 sky130_fd_sc_hd__mux2_1 _264_ (.A0(\pend_idx[1] ),
    .A1(_065_),
    .S(_089_),
    .X(_129_));
 sky130_fd_sc_hd__clkbuf_1 _265_ (.A(_129_),
    .X(_010_));
 sky130_fd_sc_hd__mux2_1 _266_ (.A0(\pend_tag[0] ),
    .A1(net3),
    .S(_089_),
    .X(_130_));
 sky130_fd_sc_hd__clkbuf_1 _267_ (.A(_130_),
    .X(_011_));
 sky130_fd_sc_hd__mux2_1 _268_ (.A0(\pend_tag[1] ),
    .A1(net4),
    .S(_089_),
    .X(_131_));
 sky130_fd_sc_hd__clkbuf_1 _269_ (.A(_131_),
    .X(_012_));
 sky130_fd_sc_hd__mux2_1 _270_ (.A0(\pend_tag[2] ),
    .A1(net5),
    .S(_089_),
    .X(_132_));
 sky130_fd_sc_hd__clkbuf_1 _271_ (.A(_132_),
    .X(_013_));
 sky130_fd_sc_hd__mux2_1 _272_ (.A0(\pend_tag[3] ),
    .A1(net6),
    .S(_089_),
    .X(_133_));
 sky130_fd_sc_hd__clkbuf_1 _273_ (.A(_133_),
    .X(_014_));
 sky130_fd_sc_hd__mux4_1 _274_ (.A0(\lru_bit[0] ),
    .A1(\lru_bit[1] ),
    .A2(\lru_bit[2] ),
    .A3(\lru_bit[3] ),
    .S0(_064_),
    .S1(_065_),
    .X(_134_));
 sky130_fd_sc_hd__mux2_1 _275_ (.A0(net74),
    .A1(_134_),
    .S(_089_),
    .X(_135_));
 sky130_fd_sc_hd__clkbuf_1 _276_ (.A(_135_),
    .X(_015_));
 sky130_fd_sc_hd__a32o_1 _277_ (.A1(_060_),
    .A2(_075_),
    .A3(_087_),
    .B1(_093_),
    .B2(busy),
    .X(_136_));
 sky130_fd_sc_hd__inv_2 _278_ (.A(\miss_countdown[0] ),
    .Y(_137_));
 sky130_fd_sc_hd__mux2_1 _279_ (.A0(_090_),
    .A1(_136_),
    .S(_137_),
    .X(_138_));
 sky130_fd_sc_hd__clkbuf_1 _280_ (.A(_138_),
    .X(_016_));
 sky130_fd_sc_hd__a21bo_1 _281_ (.A1(_137_),
    .A2(_136_),
    .B1_N(\miss_countdown[1] ),
    .X(_139_));
 sky130_fd_sc_hd__or3b_1 _282_ (.A(\miss_countdown[0] ),
    .B(\miss_countdown[1] ),
    .C_N(_136_),
    .X(_140_));
 sky130_fd_sc_hd__a21oi_1 _283_ (.A1(_139_),
    .A2(_140_),
    .B1(_089_),
    .Y(_017_));
 sky130_fd_sc_hd__a221o_1 _284_ (.A1(_092_),
    .A2(_136_),
    .B1(_140_),
    .B2(net36),
    .C1(_089_),
    .X(_018_));
 sky130_fd_sc_hd__a211oi_1 _285_ (.A1(busy),
    .A2(_092_),
    .B1(_089_),
    .C1(_091_),
    .Y(_019_));
 sky130_fd_sc_hd__or2_1 _286_ (.A(\valid_way0[0] ),
    .B(_123_),
    .X(_141_));
 sky130_fd_sc_hd__clkbuf_1 _287_ (.A(_141_),
    .X(_020_));
 sky130_fd_sc_hd__a31o_1 _288_ (.A1(_097_),
    .A2(_105_),
    .A3(_112_),
    .B1(net38),
    .X(_021_));
 sky130_fd_sc_hd__a31o_1 _289_ (.A1(_097_),
    .A2(_106_),
    .A3(_112_),
    .B1(net37),
    .X(_022_));
 sky130_fd_sc_hd__a31o_1 _290_ (.A1(\pend_idx[0] ),
    .A2(\pend_idx[1] ),
    .A3(_097_),
    .B1(net25),
    .X(_023_));
 sky130_fd_sc_hd__a31o_1 _291_ (.A1(\valid_way0[0] ),
    .A2(_097_),
    .A3(_104_),
    .B1(net33),
    .X(_024_));
 sky130_fd_sc_hd__a31o_1 _292_ (.A1(\valid_way0[1] ),
    .A2(_097_),
    .A3(_105_),
    .B1(net23),
    .X(_025_));
 sky130_fd_sc_hd__a31o_1 _293_ (.A1(\valid_way0[2] ),
    .A2(_097_),
    .A3(_106_),
    .B1(net26),
    .X(_026_));
 sky130_fd_sc_hd__a21o_1 _294_ (.A1(_097_),
    .A2(_110_),
    .B1(net30),
    .X(_027_));
 sky130_fd_sc_hd__and3_2 _295_ (.A(_096_),
    .B(_105_),
    .C(_114_),
    .X(_142_));
 sky130_fd_sc_hd__mux2_1 _296_ (.A0(net63),
    .A1(\pend_tag[0] ),
    .S(_142_),
    .X(_143_));
 sky130_fd_sc_hd__clkbuf_1 _297_ (.A(_143_),
    .X(_028_));
 sky130_fd_sc_hd__mux2_1 _298_ (.A0(net51),
    .A1(\pend_tag[1] ),
    .S(_142_),
    .X(_144_));
 sky130_fd_sc_hd__clkbuf_1 _299_ (.A(_144_),
    .X(_029_));
 sky130_fd_sc_hd__mux2_1 _300_ (.A0(net54),
    .A1(\pend_tag[2] ),
    .S(_142_),
    .X(_145_));
 sky130_fd_sc_hd__clkbuf_1 _301_ (.A(_145_),
    .X(_030_));
 sky130_fd_sc_hd__mux2_1 _302_ (.A0(net60),
    .A1(\pend_tag[3] ),
    .S(_142_),
    .X(_146_));
 sky130_fd_sc_hd__clkbuf_1 _303_ (.A(_146_),
    .X(_031_));
 sky130_fd_sc_hd__and3_2 _304_ (.A(_096_),
    .B(_106_),
    .C(_114_),
    .X(_147_));
 sky130_fd_sc_hd__mux2_1 _305_ (.A0(net70),
    .A1(\pend_tag[0] ),
    .S(_147_),
    .X(_148_));
 sky130_fd_sc_hd__clkbuf_1 _306_ (.A(_148_),
    .X(_032_));
 sky130_fd_sc_hd__mux2_1 _307_ (.A0(net67),
    .A1(\pend_tag[1] ),
    .S(_147_),
    .X(_149_));
 sky130_fd_sc_hd__clkbuf_1 _308_ (.A(_149_),
    .X(_033_));
 sky130_fd_sc_hd__mux2_1 _309_ (.A0(net65),
    .A1(\pend_tag[2] ),
    .S(_147_),
    .X(_150_));
 sky130_fd_sc_hd__clkbuf_1 _310_ (.A(_150_),
    .X(_034_));
 sky130_fd_sc_hd__mux2_1 _311_ (.A0(net52),
    .A1(\pend_tag[3] ),
    .S(_147_),
    .X(_151_));
 sky130_fd_sc_hd__clkbuf_1 _312_ (.A(_151_),
    .X(_035_));
 sky130_fd_sc_hd__and3_2 _313_ (.A(_096_),
    .B(_103_),
    .C(_114_),
    .X(_152_));
 sky130_fd_sc_hd__mux2_1 _314_ (.A0(net59),
    .A1(\pend_tag[0] ),
    .S(_152_),
    .X(_153_));
 sky130_fd_sc_hd__clkbuf_1 _315_ (.A(_153_),
    .X(_036_));
 sky130_fd_sc_hd__mux2_1 _316_ (.A0(net69),
    .A1(\pend_tag[1] ),
    .S(_152_),
    .X(_154_));
 sky130_fd_sc_hd__clkbuf_1 _317_ (.A(_154_),
    .X(_037_));
 sky130_fd_sc_hd__mux2_1 _318_ (.A0(net56),
    .A1(\pend_tag[2] ),
    .S(_152_),
    .X(_155_));
 sky130_fd_sc_hd__clkbuf_1 _319_ (.A(_155_),
    .X(_038_));
 sky130_fd_sc_hd__mux2_1 _320_ (.A0(net55),
    .A1(\pend_tag[3] ),
    .S(_152_),
    .X(_156_));
 sky130_fd_sc_hd__clkbuf_1 _321_ (.A(_156_),
    .X(_039_));
 sky130_fd_sc_hd__nor2_2 _322_ (.A(_109_),
    .B(_112_),
    .Y(_157_));
 sky130_fd_sc_hd__nand2_1 _323_ (.A(_157_),
    .B(_123_),
    .Y(_158_));
 sky130_fd_sc_hd__a22o_1 _324_ (.A1(_157_),
    .A2(_122_),
    .B1(_158_),
    .B2(net29),
    .X(_040_));
 sky130_fd_sc_hd__a22o_1 _325_ (.A1(_157_),
    .A2(_125_),
    .B1(_158_),
    .B2(net32),
    .X(_041_));
 sky130_fd_sc_hd__a22o_1 _326_ (.A1(_157_),
    .A2(_126_),
    .B1(_158_),
    .B2(net28),
    .X(_042_));
 sky130_fd_sc_hd__a22o_1 _327_ (.A1(_157_),
    .A2(_127_),
    .B1(_158_),
    .B2(net31),
    .X(_043_));
 sky130_fd_sc_hd__and3_2 _328_ (.A(_096_),
    .B(_105_),
    .C(_157_),
    .X(_159_));
 sky130_fd_sc_hd__mux2_1 _329_ (.A0(net50),
    .A1(\pend_tag[0] ),
    .S(_159_),
    .X(_160_));
 sky130_fd_sc_hd__clkbuf_1 _330_ (.A(_160_),
    .X(_044_));
 sky130_fd_sc_hd__mux2_1 _331_ (.A0(net47),
    .A1(\pend_tag[1] ),
    .S(_159_),
    .X(_161_));
 sky130_fd_sc_hd__clkbuf_1 _332_ (.A(_161_),
    .X(_045_));
 sky130_fd_sc_hd__mux2_1 _333_ (.A0(net53),
    .A1(\pend_tag[2] ),
    .S(_159_),
    .X(_162_));
 sky130_fd_sc_hd__clkbuf_1 _334_ (.A(_162_),
    .X(_046_));
 sky130_fd_sc_hd__mux2_1 _335_ (.A0(net46),
    .A1(\pend_tag[3] ),
    .S(_159_),
    .X(_163_));
 sky130_fd_sc_hd__clkbuf_1 _336_ (.A(_163_),
    .X(_047_));
 sky130_fd_sc_hd__and3_2 _337_ (.A(_096_),
    .B(_106_),
    .C(_157_),
    .X(_164_));
 sky130_fd_sc_hd__mux2_1 _338_ (.A0(net66),
    .A1(\pend_tag[0] ),
    .S(_164_),
    .X(_165_));
 sky130_fd_sc_hd__clkbuf_1 _339_ (.A(_165_),
    .X(_048_));
 sky130_fd_sc_hd__mux2_1 _340_ (.A0(net48),
    .A1(\pend_tag[1] ),
    .S(_164_),
    .X(_166_));
 sky130_fd_sc_hd__clkbuf_1 _341_ (.A(_166_),
    .X(_049_));
 sky130_fd_sc_hd__mux2_1 _342_ (.A0(net72),
    .A1(\pend_tag[2] ),
    .S(_164_),
    .X(_167_));
 sky130_fd_sc_hd__clkbuf_1 _343_ (.A(_167_),
    .X(_050_));
 sky130_fd_sc_hd__mux2_1 _344_ (.A0(net58),
    .A1(\pend_tag[3] ),
    .S(_164_),
    .X(_168_));
 sky130_fd_sc_hd__clkbuf_1 _345_ (.A(_168_),
    .X(_051_));
 sky130_fd_sc_hd__and3_2 _346_ (.A(_096_),
    .B(_103_),
    .C(_157_),
    .X(_169_));
 sky130_fd_sc_hd__mux2_1 _347_ (.A0(net45),
    .A1(\pend_tag[0] ),
    .S(_169_),
    .X(_170_));
 sky130_fd_sc_hd__clkbuf_1 _348_ (.A(_170_),
    .X(_052_));
 sky130_fd_sc_hd__mux2_1 _349_ (.A0(net71),
    .A1(\pend_tag[1] ),
    .S(_169_),
    .X(_171_));
 sky130_fd_sc_hd__clkbuf_1 _350_ (.A(_171_),
    .X(_053_));
 sky130_fd_sc_hd__mux2_1 _351_ (.A0(net64),
    .A1(\pend_tag[2] ),
    .S(_169_),
    .X(_172_));
 sky130_fd_sc_hd__clkbuf_1 _352_ (.A(_172_),
    .X(_054_));
 sky130_fd_sc_hd__mux2_1 _353_ (.A0(net44),
    .A1(\pend_tag[3] ),
    .S(_169_),
    .X(_173_));
 sky130_fd_sc_hd__clkbuf_1 _354_ (.A(_173_),
    .X(_055_));
 sky130_fd_sc_hd__nor2_1 _355_ (.A(_064_),
    .B(_065_),
    .Y(_174_));
 sky130_fd_sc_hd__o221a_1 _356_ (.A1(_174_),
    .A2(_099_),
    .B1(_104_),
    .B2(_095_),
    .C1(_118_),
    .X(_175_));
 sky130_fd_sc_hd__mux2_1 _357_ (.A0(net61),
    .A1(_115_),
    .S(_175_),
    .X(_176_));
 sky130_fd_sc_hd__clkbuf_1 _358_ (.A(_176_),
    .X(_056_));
 sky130_fd_sc_hd__and2b_1 _359_ (.A_N(_065_),
    .B(_064_),
    .X(_177_));
 sky130_fd_sc_hd__o221a_1 _360_ (.A1(_177_),
    .A2(_099_),
    .B1(_105_),
    .B2(_095_),
    .C1(_118_),
    .X(_178_));
 sky130_fd_sc_hd__mux2_1 _361_ (.A0(net57),
    .A1(_115_),
    .S(_178_),
    .X(_179_));
 sky130_fd_sc_hd__clkbuf_1 _362_ (.A(_179_),
    .X(_057_));
 sky130_fd_sc_hd__and2b_1 _363_ (.A_N(_064_),
    .B(_065_),
    .X(_180_));
 sky130_fd_sc_hd__o221a_1 _364_ (.A1(_180_),
    .A2(_099_),
    .B1(_106_),
    .B2(_095_),
    .C1(_118_),
    .X(_181_));
 sky130_fd_sc_hd__mux2_1 _365_ (.A0(net62),
    .A1(_115_),
    .S(_181_),
    .X(_182_));
 sky130_fd_sc_hd__clkbuf_1 _366_ (.A(_182_),
    .X(_058_));
 sky130_fd_sc_hd__dfrtp_1 _367_ (.CLK(clknet_3_3__leaf_clk),
    .D(_002_),
    .RESET_B(net20),
    .Q(\lru_bit[3] ));
 sky130_fd_sc_hd__dfrtp_1 _368_ (.CLK(clknet_3_7__leaf_clk),
    .D(_003_),
    .RESET_B(net20),
    .Q(net10));
 sky130_fd_sc_hd__dfrtp_1 _369_ (.CLK(clknet_3_7__leaf_clk),
    .D(_004_),
    .RESET_B(net20),
    .Q(net13));
 sky130_fd_sc_hd__dfrtp_1 _370_ (.CLK(clknet_3_5__leaf_clk),
    .D(_005_),
    .RESET_B(net18),
    .Q(\tag_way0[0][0] ));
 sky130_fd_sc_hd__dfrtp_1 _371_ (.CLK(clknet_3_6__leaf_clk),
    .D(_006_),
    .RESET_B(net20),
    .Q(\tag_way0[0][1] ));
 sky130_fd_sc_hd__dfrtp_1 _372_ (.CLK(clknet_3_4__leaf_clk),
    .D(_007_),
    .RESET_B(net18),
    .Q(\tag_way0[0][2] ));
 sky130_fd_sc_hd__dfrtp_1 _373_ (.CLK(clknet_3_5__leaf_clk),
    .D(_008_),
    .RESET_B(net18),
    .Q(\tag_way0[0][3] ));
 sky130_fd_sc_hd__dfrtp_1 _374_ (.CLK(clknet_3_2__leaf_clk),
    .D(_001_),
    .RESET_B(net19),
    .Q(net15));
 sky130_fd_sc_hd__dfrtp_4 _375_ (.CLK(clknet_3_7__leaf_clk),
    .D(_009_),
    .RESET_B(net20),
    .Q(\pend_idx[0] ));
 sky130_fd_sc_hd__dfrtp_4 _376_ (.CLK(clknet_3_7__leaf_clk),
    .D(_010_),
    .RESET_B(net20),
    .Q(\pend_idx[1] ));
 sky130_fd_sc_hd__dfrtp_4 _377_ (.CLK(clknet_3_0__leaf_clk),
    .D(_011_),
    .RESET_B(net16),
    .Q(\pend_tag[0] ));
 sky130_fd_sc_hd__dfrtp_4 _378_ (.CLK(clknet_3_2__leaf_clk),
    .D(_012_),
    .RESET_B(net19),
    .Q(\pend_tag[1] ));
 sky130_fd_sc_hd__dfrtp_4 _379_ (.CLK(clknet_3_0__leaf_clk),
    .D(_013_),
    .RESET_B(net16),
    .Q(\pend_tag[2] ));
 sky130_fd_sc_hd__dfrtp_4 _380_ (.CLK(clknet_3_0__leaf_clk),
    .D(_014_),
    .RESET_B(net16),
    .Q(\pend_tag[3] ));
 sky130_fd_sc_hd__dfrtp_1 _381_ (.CLK(clknet_3_6__leaf_clk),
    .D(_015_),
    .RESET_B(net20),
    .Q(pend_choose_way1));
 sky130_fd_sc_hd__dfrtp_4 _382_ (.CLK(clknet_3_3__leaf_clk),
    .D(_000_),
    .RESET_B(net19),
    .Q(busy));
 sky130_fd_sc_hd__dfrtp_1 _383_ (.CLK(clknet_3_3__leaf_clk),
    .D(_016_),
    .RESET_B(net19),
    .Q(\miss_countdown[0] ));
 sky130_fd_sc_hd__dfrtp_1 _384_ (.CLK(clknet_3_3__leaf_clk),
    .D(_017_),
    .RESET_B(net19),
    .Q(\miss_countdown[1] ));
 sky130_fd_sc_hd__dfrtp_1 _385_ (.CLK(clknet_3_3__leaf_clk),
    .D(_018_),
    .RESET_B(net19),
    .Q(\miss_countdown[2] ));
 sky130_fd_sc_hd__dfrtp_1 _386_ (.CLK(clknet_3_3__leaf_clk),
    .D(net42),
    .RESET_B(net21),
    .Q(\miss_countdown[3] ));
 sky130_fd_sc_hd__dfrtp_1 _387_ (.CLK(clknet_3_4__leaf_clk),
    .D(_020_),
    .RESET_B(net18),
    .Q(\valid_way0[0] ));
 sky130_fd_sc_hd__dfrtp_1 _388_ (.CLK(clknet_3_6__leaf_clk),
    .D(_021_),
    .RESET_B(net20),
    .Q(\valid_way0[1] ));
 sky130_fd_sc_hd__dfrtp_1 _389_ (.CLK(clknet_3_7__leaf_clk),
    .D(_022_),
    .RESET_B(net20),
    .Q(\valid_way0[2] ));
 sky130_fd_sc_hd__dfrtp_1 _390_ (.CLK(clknet_3_7__leaf_clk),
    .D(_023_),
    .RESET_B(net20),
    .Q(\valid_way0[3] ));
 sky130_fd_sc_hd__dfrtp_1 _391_ (.CLK(clknet_3_5__leaf_clk),
    .D(net34),
    .RESET_B(net18),
    .Q(\valid_way1[0] ));
 sky130_fd_sc_hd__dfrtp_1 _392_ (.CLK(clknet_3_5__leaf_clk),
    .D(net24),
    .RESET_B(net18),
    .Q(\valid_way1[1] ));
 sky130_fd_sc_hd__dfrtp_1 _393_ (.CLK(clknet_3_5__leaf_clk),
    .D(net27),
    .RESET_B(net18),
    .Q(\valid_way1[2] ));
 sky130_fd_sc_hd__dfrtp_1 _394_ (.CLK(clknet_3_7__leaf_clk),
    .D(_027_),
    .RESET_B(net20),
    .Q(\valid_way1[3] ));
 sky130_fd_sc_hd__dfrtp_1 _395_ (.CLK(clknet_3_0__leaf_clk),
    .D(_028_),
    .RESET_B(net16),
    .Q(\tag_way0[1][0] ));
 sky130_fd_sc_hd__dfrtp_1 _396_ (.CLK(clknet_3_2__leaf_clk),
    .D(_029_),
    .RESET_B(net19),
    .Q(\tag_way0[1][1] ));
 sky130_fd_sc_hd__dfrtp_1 _397_ (.CLK(clknet_3_0__leaf_clk),
    .D(_030_),
    .RESET_B(net16),
    .Q(\tag_way0[1][2] ));
 sky130_fd_sc_hd__dfrtp_1 _398_ (.CLK(clknet_3_1__leaf_clk),
    .D(_031_),
    .RESET_B(net17),
    .Q(\tag_way0[1][3] ));
 sky130_fd_sc_hd__dfrtp_1 _399_ (.CLK(clknet_3_0__leaf_clk),
    .D(_032_),
    .RESET_B(net16),
    .Q(\tag_way0[2][0] ));
 sky130_fd_sc_hd__dfrtp_1 _400_ (.CLK(clknet_3_2__leaf_clk),
    .D(_033_),
    .RESET_B(net19),
    .Q(\tag_way0[2][1] ));
 sky130_fd_sc_hd__dfrtp_1 _401_ (.CLK(clknet_3_0__leaf_clk),
    .D(_034_),
    .RESET_B(net17),
    .Q(\tag_way0[2][2] ));
 sky130_fd_sc_hd__dfrtp_1 _402_ (.CLK(clknet_3_1__leaf_clk),
    .D(_035_),
    .RESET_B(net17),
    .Q(\tag_way0[2][3] ));
 sky130_fd_sc_hd__dfrtp_1 _403_ (.CLK(clknet_3_0__leaf_clk),
    .D(_036_),
    .RESET_B(net17),
    .Q(\tag_way0[3][0] ));
 sky130_fd_sc_hd__dfrtp_1 _404_ (.CLK(clknet_3_2__leaf_clk),
    .D(_037_),
    .RESET_B(net19),
    .Q(\tag_way0[3][1] ));
 sky130_fd_sc_hd__dfrtp_1 _405_ (.CLK(clknet_3_2__leaf_clk),
    .D(_038_),
    .RESET_B(net17),
    .Q(\tag_way0[3][2] ));
 sky130_fd_sc_hd__dfrtp_1 _406_ (.CLK(clknet_3_0__leaf_clk),
    .D(_039_),
    .RESET_B(net17),
    .Q(\tag_way0[3][3] ));
 sky130_fd_sc_hd__dfrtp_1 _407_ (.CLK(clknet_3_4__leaf_clk),
    .D(_040_),
    .RESET_B(net18),
    .Q(\tag_way1[0][0] ));
 sky130_fd_sc_hd__dfrtp_1 _408_ (.CLK(clknet_3_6__leaf_clk),
    .D(_041_),
    .RESET_B(net20),
    .Q(\tag_way1[0][1] ));
 sky130_fd_sc_hd__dfrtp_1 _409_ (.CLK(clknet_3_4__leaf_clk),
    .D(_042_),
    .RESET_B(net9),
    .Q(\tag_way1[0][2] ));
 sky130_fd_sc_hd__dfrtp_1 _410_ (.CLK(clknet_3_5__leaf_clk),
    .D(_043_),
    .RESET_B(net18),
    .Q(\tag_way1[0][3] ));
 sky130_fd_sc_hd__dfrtp_1 _411_ (.CLK(clknet_3_1__leaf_clk),
    .D(_044_),
    .RESET_B(net16),
    .Q(\tag_way1[1][0] ));
 sky130_fd_sc_hd__dfrtp_1 _412_ (.CLK(clknet_3_3__leaf_clk),
    .D(_045_),
    .RESET_B(net19),
    .Q(\tag_way1[1][1] ));
 sky130_fd_sc_hd__dfrtp_1 _413_ (.CLK(clknet_3_1__leaf_clk),
    .D(_046_),
    .RESET_B(net16),
    .Q(\tag_way1[1][2] ));
 sky130_fd_sc_hd__dfrtp_1 _414_ (.CLK(clknet_3_5__leaf_clk),
    .D(_047_),
    .RESET_B(net18),
    .Q(\tag_way1[1][3] ));
 sky130_fd_sc_hd__dfrtp_1 _415_ (.CLK(clknet_3_1__leaf_clk),
    .D(_048_),
    .RESET_B(net16),
    .Q(\tag_way1[2][0] ));
 sky130_fd_sc_hd__dfrtp_1 _416_ (.CLK(clknet_3_2__leaf_clk),
    .D(_049_),
    .RESET_B(net19),
    .Q(\tag_way1[2][1] ));
 sky130_fd_sc_hd__dfrtp_1 _417_ (.CLK(clknet_3_0__leaf_clk),
    .D(_050_),
    .RESET_B(net16),
    .Q(\tag_way1[2][2] ));
 sky130_fd_sc_hd__dfrtp_1 _418_ (.CLK(clknet_3_1__leaf_clk),
    .D(_051_),
    .RESET_B(net18),
    .Q(\tag_way1[2][3] ));
 sky130_fd_sc_hd__dfrtp_1 _419_ (.CLK(clknet_3_1__leaf_clk),
    .D(_052_),
    .RESET_B(net16),
    .Q(\tag_way1[3][0] ));
 sky130_fd_sc_hd__dfrtp_1 _420_ (.CLK(clknet_3_3__leaf_clk),
    .D(_053_),
    .RESET_B(net19),
    .Q(\tag_way1[3][1] ));
 sky130_fd_sc_hd__dfrtp_1 _421_ (.CLK(clknet_3_1__leaf_clk),
    .D(_054_),
    .RESET_B(net16),
    .Q(\tag_way1[3][2] ));
 sky130_fd_sc_hd__dfrtp_1 _422_ (.CLK(clknet_3_4__leaf_clk),
    .D(_055_),
    .RESET_B(net18),
    .Q(\tag_way1[3][3] ));
 sky130_fd_sc_hd__dfrtp_1 _423_ (.CLK(clknet_3_6__leaf_clk),
    .D(_056_),
    .RESET_B(net21),
    .Q(\lru_bit[0] ));
 sky130_fd_sc_hd__dfrtp_1 _424_ (.CLK(clknet_3_6__leaf_clk),
    .D(_057_),
    .RESET_B(net21),
    .Q(\lru_bit[1] ));
 sky130_fd_sc_hd__dfrtp_1 _425_ (.CLK(clknet_3_3__leaf_clk),
    .D(_058_),
    .RESET_B(net21),
    .Q(\lru_bit[2] ));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_1 _427_ (.A(net10),
    .X(net11));
 sky130_fd_sc_hd__clkbuf_1 _428_ (.A(net13),
    .X(net12));
 sky130_fd_sc_hd__decap_3 PHY_0 ();
 sky130_fd_sc_hd__decap_3 PHY_1 ();
 sky130_fd_sc_hd__decap_3 PHY_2 ();
 sky130_fd_sc_hd__decap_3 PHY_3 ();
 sky130_fd_sc_hd__decap_3 PHY_4 ();
 sky130_fd_sc_hd__decap_3 PHY_5 ();
 sky130_fd_sc_hd__decap_3 PHY_6 ();
 sky130_fd_sc_hd__decap_3 PHY_7 ();
 sky130_fd_sc_hd__decap_3 PHY_8 ();
 sky130_fd_sc_hd__decap_3 PHY_9 ();
 sky130_fd_sc_hd__decap_3 PHY_10 ();
 sky130_fd_sc_hd__decap_3 PHY_11 ();
 sky130_fd_sc_hd__decap_3 PHY_12 ();
 sky130_fd_sc_hd__decap_3 PHY_13 ();
 sky130_fd_sc_hd__decap_3 PHY_14 ();
 sky130_fd_sc_hd__decap_3 PHY_15 ();
 sky130_fd_sc_hd__decap_3 PHY_16 ();
 sky130_fd_sc_hd__decap_3 PHY_17 ();
 sky130_fd_sc_hd__decap_3 PHY_18 ();
 sky130_fd_sc_hd__decap_3 PHY_19 ();
 sky130_fd_sc_hd__decap_3 PHY_20 ();
 sky130_fd_sc_hd__decap_3 PHY_21 ();
 sky130_fd_sc_hd__decap_3 PHY_22 ();
 sky130_fd_sc_hd__decap_3 PHY_23 ();
 sky130_fd_sc_hd__decap_3 PHY_24 ();
 sky130_fd_sc_hd__decap_3 PHY_25 ();
 sky130_fd_sc_hd__decap_3 PHY_26 ();
 sky130_fd_sc_hd__decap_3 PHY_27 ();
 sky130_fd_sc_hd__decap_3 PHY_28 ();
 sky130_fd_sc_hd__decap_3 PHY_29 ();
 sky130_fd_sc_hd__decap_3 PHY_30 ();
 sky130_fd_sc_hd__decap_3 PHY_31 ();
 sky130_fd_sc_hd__decap_3 PHY_32 ();
 sky130_fd_sc_hd__decap_3 PHY_33 ();
 sky130_fd_sc_hd__decap_3 PHY_34 ();
 sky130_fd_sc_hd__decap_3 PHY_35 ();
 sky130_fd_sc_hd__decap_3 PHY_36 ();
 sky130_fd_sc_hd__decap_3 PHY_37 ();
 sky130_fd_sc_hd__decap_3 PHY_38 ();
 sky130_fd_sc_hd__decap_3 PHY_39 ();
 sky130_fd_sc_hd__decap_3 PHY_40 ();
 sky130_fd_sc_hd__decap_3 PHY_41 ();
 sky130_fd_sc_hd__decap_3 PHY_42 ();
 sky130_fd_sc_hd__decap_3 PHY_43 ();
 sky130_fd_sc_hd__decap_3 PHY_44 ();
 sky130_fd_sc_hd__decap_3 PHY_45 ();
 sky130_fd_sc_hd__decap_3 PHY_46 ();
 sky130_fd_sc_hd__decap_3 PHY_47 ();
 sky130_fd_sc_hd__decap_3 PHY_48 ();
 sky130_fd_sc_hd__decap_3 PHY_49 ();
 sky130_fd_sc_hd__decap_3 PHY_50 ();
 sky130_fd_sc_hd__decap_3 PHY_51 ();
 sky130_fd_sc_hd__decap_3 PHY_52 ();
 sky130_fd_sc_hd__decap_3 PHY_53 ();
 sky130_fd_sc_hd__decap_3 PHY_54 ();
 sky130_fd_sc_hd__decap_3 PHY_55 ();
 sky130_fd_sc_hd__decap_3 PHY_56 ();
 sky130_fd_sc_hd__decap_3 PHY_57 ();
 sky130_fd_sc_hd__decap_3 PHY_58 ();
 sky130_fd_sc_hd__decap_3 PHY_59 ();
 sky130_fd_sc_hd__decap_3 PHY_60 ();
 sky130_fd_sc_hd__decap_3 PHY_61 ();
 sky130_fd_sc_hd__decap_3 PHY_62 ();
 sky130_fd_sc_hd__decap_3 PHY_63 ();
 sky130_fd_sc_hd__decap_3 PHY_64 ();
 sky130_fd_sc_hd__decap_3 PHY_65 ();
 sky130_fd_sc_hd__decap_3 PHY_66 ();
 sky130_fd_sc_hd__decap_3 PHY_67 ();
 sky130_fd_sc_hd__decap_3 PHY_68 ();
 sky130_fd_sc_hd__decap_3 PHY_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_198 ();
 sky130_fd_sc_hd__buf_2 input1 (.A(req_addr[2]),
    .X(net1));
 sky130_fd_sc_hd__buf_2 input2 (.A(req_addr[3]),
    .X(net2));
 sky130_fd_sc_hd__dlymetal6s2s_1 input3 (.A(req_addr[4]),
    .X(net3));
 sky130_fd_sc_hd__buf_1 input4 (.A(req_addr[5]),
    .X(net4));
 sky130_fd_sc_hd__dlymetal6s2s_1 input5 (.A(req_addr[6]),
    .X(net5));
 sky130_fd_sc_hd__clkbuf_2 input6 (.A(req_addr[7]),
    .X(net6));
 sky130_fd_sc_hd__buf_1 input7 (.A(req_valid),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_1 input8 (.A(resp_ready),
    .X(net8));
 sky130_fd_sc_hd__clkbuf_2 input9 (.A(rst_n),
    .X(net9));
 sky130_fd_sc_hd__buf_2 output10 (.A(net10),
    .X(hit));
 sky130_fd_sc_hd__clkbuf_4 output11 (.A(net11),
    .X(latency_cycles[0]));
 sky130_fd_sc_hd__clkbuf_4 output12 (.A(net12),
    .X(latency_cycles[1]));
 sky130_fd_sc_hd__clkbuf_4 output13 (.A(net13),
    .X(latency_cycles[2]));
 sky130_fd_sc_hd__clkbuf_4 output14 (.A(net14),
    .X(req_ready));
 sky130_fd_sc_hd__clkbuf_4 output15 (.A(net15),
    .X(resp_valid));
 sky130_fd_sc_hd__buf_4 fanout16 (.A(net9),
    .X(net16));
 sky130_fd_sc_hd__buf_2 fanout17 (.A(net9),
    .X(net17));
 sky130_fd_sc_hd__buf_4 fanout18 (.A(net9),
    .X(net18));
 sky130_fd_sc_hd__buf_4 fanout19 (.A(net21),
    .X(net19));
 sky130_fd_sc_hd__buf_4 fanout20 (.A(net21),
    .X(net20));
 sky130_fd_sc_hd__buf_2 fanout21 (.A(net9),
    .X(net21));
 sky130_fd_sc_hd__conb_1 cache_controller_22 (.LO(net22));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_0__f_clk (.A(clknet_0_clk),
    .X(clknet_3_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_1__f_clk (.A(clknet_0_clk),
    .X(clknet_3_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_2__f_clk (.A(clknet_0_clk),
    .X(clknet_3_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_3__f_clk (.A(clknet_0_clk),
    .X(clknet_3_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_4__f_clk (.A(clknet_0_clk),
    .X(clknet_3_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_5__f_clk (.A(clknet_0_clk),
    .X(clknet_3_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_6__f_clk (.A(clknet_0_clk),
    .X(clknet_3_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_7__f_clk (.A(clknet_0_clk),
    .X(clknet_3_7__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold1 (.A(\valid_way1[1] ),
    .X(net23));
 sky130_fd_sc_hd__dlygate4sd3_1 hold2 (.A(_025_),
    .X(net24));
 sky130_fd_sc_hd__dlygate4sd3_1 hold3 (.A(\valid_way0[3] ),
    .X(net25));
 sky130_fd_sc_hd__dlygate4sd3_1 hold4 (.A(\valid_way1[2] ),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 hold5 (.A(_026_),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold6 (.A(\tag_way1[0][2] ),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold7 (.A(\tag_way1[0][0] ),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold8 (.A(\valid_way1[3] ),
    .X(net30));
 sky130_fd_sc_hd__dlygate4sd3_1 hold9 (.A(\tag_way1[0][3] ),
    .X(net31));
 sky130_fd_sc_hd__dlygate4sd3_1 hold10 (.A(\tag_way1[0][1] ),
    .X(net32));
 sky130_fd_sc_hd__dlygate4sd3_1 hold11 (.A(\valid_way1[0] ),
    .X(net33));
 sky130_fd_sc_hd__dlygate4sd3_1 hold12 (.A(_024_),
    .X(net34));
 sky130_fd_sc_hd__dlygate4sd3_1 hold13 (.A(\tag_way0[0][3] ),
    .X(net35));
 sky130_fd_sc_hd__dlygate4sd3_1 hold14 (.A(\miss_countdown[2] ),
    .X(net36));
 sky130_fd_sc_hd__dlygate4sd3_1 hold15 (.A(\valid_way0[2] ),
    .X(net37));
 sky130_fd_sc_hd__dlygate4sd3_1 hold16 (.A(\valid_way0[1] ),
    .X(net38));
 sky130_fd_sc_hd__dlygate4sd3_1 hold17 (.A(\tag_way0[0][2] ),
    .X(net39));
 sky130_fd_sc_hd__dlygate4sd3_1 hold18 (.A(\tag_way0[0][1] ),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 hold19 (.A(\miss_countdown[3] ),
    .X(net41));
 sky130_fd_sc_hd__dlygate4sd3_1 hold20 (.A(_019_),
    .X(net42));
 sky130_fd_sc_hd__dlygate4sd3_1 hold21 (.A(\tag_way0[0][0] ),
    .X(net43));
 sky130_fd_sc_hd__dlygate4sd3_1 hold22 (.A(\tag_way1[3][3] ),
    .X(net44));
 sky130_fd_sc_hd__dlygate4sd3_1 hold23 (.A(\tag_way1[3][0] ),
    .X(net45));
 sky130_fd_sc_hd__dlygate4sd3_1 hold24 (.A(\tag_way1[1][3] ),
    .X(net46));
 sky130_fd_sc_hd__dlygate4sd3_1 hold25 (.A(\tag_way1[1][1] ),
    .X(net47));
 sky130_fd_sc_hd__dlygate4sd3_1 hold26 (.A(\tag_way1[2][1] ),
    .X(net48));
 sky130_fd_sc_hd__dlygate4sd3_1 hold27 (.A(net13),
    .X(net49));
 sky130_fd_sc_hd__dlygate4sd3_1 hold28 (.A(\tag_way1[1][0] ),
    .X(net50));
 sky130_fd_sc_hd__dlygate4sd3_1 hold29 (.A(\tag_way0[1][1] ),
    .X(net51));
 sky130_fd_sc_hd__dlygate4sd3_1 hold30 (.A(\tag_way0[2][3] ),
    .X(net52));
 sky130_fd_sc_hd__dlygate4sd3_1 hold31 (.A(\tag_way1[1][2] ),
    .X(net53));
 sky130_fd_sc_hd__dlygate4sd3_1 hold32 (.A(\tag_way0[1][2] ),
    .X(net54));
 sky130_fd_sc_hd__dlygate4sd3_1 hold33 (.A(\tag_way0[3][3] ),
    .X(net55));
 sky130_fd_sc_hd__dlygate4sd3_1 hold34 (.A(\tag_way0[3][2] ),
    .X(net56));
 sky130_fd_sc_hd__dlygate4sd3_1 hold35 (.A(\lru_bit[1] ),
    .X(net57));
 sky130_fd_sc_hd__dlygate4sd3_1 hold36 (.A(\tag_way1[2][3] ),
    .X(net58));
 sky130_fd_sc_hd__dlygate4sd3_1 hold37 (.A(\tag_way0[3][0] ),
    .X(net59));
 sky130_fd_sc_hd__dlygate4sd3_1 hold38 (.A(\tag_way0[1][3] ),
    .X(net60));
 sky130_fd_sc_hd__dlygate4sd3_1 hold39 (.A(\lru_bit[0] ),
    .X(net61));
 sky130_fd_sc_hd__dlygate4sd3_1 hold40 (.A(\lru_bit[2] ),
    .X(net62));
 sky130_fd_sc_hd__dlygate4sd3_1 hold41 (.A(\tag_way0[1][0] ),
    .X(net63));
 sky130_fd_sc_hd__dlygate4sd3_1 hold42 (.A(\tag_way1[3][2] ),
    .X(net64));
 sky130_fd_sc_hd__dlygate4sd3_1 hold43 (.A(\tag_way0[2][2] ),
    .X(net65));
 sky130_fd_sc_hd__dlygate4sd3_1 hold44 (.A(\tag_way1[2][0] ),
    .X(net66));
 sky130_fd_sc_hd__dlygate4sd3_1 hold45 (.A(\tag_way0[2][1] ),
    .X(net67));
 sky130_fd_sc_hd__dlygate4sd3_1 hold46 (.A(\lru_bit[3] ),
    .X(net68));
 sky130_fd_sc_hd__dlygate4sd3_1 hold47 (.A(\tag_way0[3][1] ),
    .X(net69));
 sky130_fd_sc_hd__dlygate4sd3_1 hold48 (.A(\tag_way0[2][0] ),
    .X(net70));
 sky130_fd_sc_hd__dlygate4sd3_1 hold49 (.A(\tag_way1[3][1] ),
    .X(net71));
 sky130_fd_sc_hd__dlygate4sd3_1 hold50 (.A(\tag_way1[2][2] ),
    .X(net72));
 sky130_fd_sc_hd__dlygate4sd3_1 hold51 (.A(net10),
    .X(net73));
 sky130_fd_sc_hd__dlygate4sd3_1 hold52 (.A(pend_choose_way1),
    .X(net74));
 sky130_ef_sc_hd__decap_12 FILLER_0_0_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_37 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_48 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_0_81 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_90 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_110 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_113 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_125 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_133 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_0_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_0_169 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_181 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_0_189 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_1_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_52 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_1_66 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_1_74 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_96 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_111 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_1_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_144 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_156 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_193 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_2_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_2_94 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_2_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_177 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_2_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_2_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3_23 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3_53 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_3_57 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_3_86 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_92 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_130 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_151 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_3_163 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_193 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_4_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_4_65 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_4_80 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_4_118 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_4_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_177 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_4_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_4_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_5_13 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_18 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_28 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_40 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_57 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_5_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_78 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_87 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_150 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_5_162 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_193 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_6_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_6_83 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_6_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_103 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_115 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_6_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_177 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_6_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_6_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_7_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_7_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_69 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_90 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_7_98 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_7_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_7_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_181 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_14 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_8_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_29 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_49 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_67 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_93 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_8_129 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_161 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_173 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_185 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_8_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_9_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_9_25 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_9_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_9_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_87 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_91 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_9_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_128 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_155 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_193 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_10_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_10_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_10_37 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_10_82 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_10_105 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_10_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_161 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_173 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_10_185 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_10_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_10_197 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_11_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_11_12 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_11_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_11_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_66 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_78 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_90 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_11_108 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_113 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_11_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_149 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_11_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_193 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_12_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_12_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_66 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_12_78 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_12_106 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_12_114 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_12_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_181 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_12_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_12_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_13_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_55 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_13_71 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_103 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_110 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_13_120 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_128 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_136 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_145 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_157 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_166 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_185 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_13_197 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_14_7 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_13 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_17 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_37 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_14_48 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_54 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_83 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_14_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_112 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_133 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_14_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_194 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_14_197 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_15_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_15_7 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_15_28 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_15_50 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_15_77 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_15_83 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_15_87 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_92 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_15_104 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_15_133 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_155 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_15_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_181 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_15_193 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_16_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_7 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_16_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_16_25 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_16_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_16_38 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_16_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_16_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_16_78 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_100 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_107 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_16_119 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_16_132 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_16_153 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_16_203 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_31 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_17_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_17_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_67 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_17_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_17_96 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_100 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_17_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_124 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_136 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_17_148 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_167 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_178 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_17_187 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_41 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_18_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_18_82 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_101 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_18_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_204 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_19_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_9 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_13 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_19_54 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_19_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_95 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_19_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_113 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_19_162 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_19_184 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_188 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_19_203 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_20_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_20_24 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_34 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_20_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_20_85 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_20_105 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_20_123 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_20_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_20_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_20_146 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_20_158 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_168 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_20_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_194 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_21_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_21_44 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_21_90 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_21_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_21_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_128 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_149 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_21_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_167 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_21_176 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_21_200 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_204 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_10 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_14 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_22_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_37 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_49 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_61 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_22_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_107 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_22_138 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_22_146 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_162 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_170 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_22_194 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_22_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_23_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_23_34 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_23_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_23_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_86 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_93 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_23_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_119 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_143 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_23_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_189 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_23_201 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_24_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_24_19 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_55 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_24_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_24_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_102 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_114 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_24_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_164 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_174 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_186 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_194 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_25_15 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_25_23 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_25_28 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_40 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_25_52 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_25_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_67 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_25_79 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_88 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_100 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_25_119 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_25_149 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_25_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_25_176 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_25_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_26_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_12 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_26_24 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_26_82 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_26_95 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_101 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_123 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_26_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_157 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_170 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_189 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_27_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_27_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27_46 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_27_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_27_57 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_27_67 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_27_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_27_110 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_27_124 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_133 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_27_145 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_27_160 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_27_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_27_177 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27_204 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_66 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_28_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_83 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_28_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_96 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_108 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_28_120 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_28_137 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_28_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_147 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_174 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_28_186 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_28_194 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29_15 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_29_23 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29_28 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29_39 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_29_47 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_55 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_29_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_29_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_68 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_73 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_29_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_29_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_156 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_193 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_53 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_65 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_30_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_83 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_30_122 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_30_134 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_141 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_30_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_162 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_174 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_186 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_30_194 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_31_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_31_23 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_31_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_31_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_31_57 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_31_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_31_94 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_31_102 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_31_113 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_31_142 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_155 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_31_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_193 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_32_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_32_129 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_32_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_171 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_183 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_32_197 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_33_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_33_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_106 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_119 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_140 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_149 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_181 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_193 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_9 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_34_21 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_34_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_34_41 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_34_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_34_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_34_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_34_93 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_137 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_181 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_193 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_34_197 ();
 assign latency_cycles[3] = net22;
endmodule
