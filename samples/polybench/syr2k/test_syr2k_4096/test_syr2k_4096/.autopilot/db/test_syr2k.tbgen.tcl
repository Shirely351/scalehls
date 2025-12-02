set moduleName test_syr2k
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set C_modelName {test_syr2k}
set C_modelType { void 0 }
set C_modelArgList {
	{ v0 float 32 regular {axi_slave 0}  }
	{ v1 float 32 regular {axi_slave 0}  }
	{ v2 int 32 regular {bram 16777216 { 0 1 } 1 1 }  }
	{ v3 int 32 regular {bram 16777216 { 1 1 } 1 1 }  }
	{ v4 int 32 regular {bram 16777216 { 1 1 } 1 1 }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "v0", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "v1", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":24}, "offset_end" : {"in":31}} , 
 	{ "Name" : "v2", "interface" : "bram", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "v3", "interface" : "bram", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "v4", "interface" : "bram", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 62
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ v2_Addr_A sc_out sc_lv 32 signal 2 } 
	{ v2_EN_A sc_out sc_logic 1 signal 2 } 
	{ v2_WEN_A sc_out sc_lv 4 signal 2 } 
	{ v2_Din_A sc_out sc_lv 32 signal 2 } 
	{ v2_Dout_A sc_in sc_lv 32 signal 2 } 
	{ v2_Clk_A sc_out sc_logic 1 signal 2 } 
	{ v2_Rst_A sc_out sc_logic 1 signal 2 } 
	{ v2_Addr_B sc_out sc_lv 32 signal 2 } 
	{ v2_EN_B sc_out sc_logic 1 signal 2 } 
	{ v2_WEN_B sc_out sc_lv 4 signal 2 } 
	{ v2_Din_B sc_out sc_lv 32 signal 2 } 
	{ v2_Dout_B sc_in sc_lv 32 signal 2 } 
	{ v2_Clk_B sc_out sc_logic 1 signal 2 } 
	{ v2_Rst_B sc_out sc_logic 1 signal 2 } 
	{ v3_Addr_A sc_out sc_lv 32 signal 3 } 
	{ v3_EN_A sc_out sc_logic 1 signal 3 } 
	{ v3_WEN_A sc_out sc_lv 4 signal 3 } 
	{ v3_Din_A sc_out sc_lv 32 signal 3 } 
	{ v3_Dout_A sc_in sc_lv 32 signal 3 } 
	{ v3_Clk_A sc_out sc_logic 1 signal 3 } 
	{ v3_Rst_A sc_out sc_logic 1 signal 3 } 
	{ v3_Addr_B sc_out sc_lv 32 signal 3 } 
	{ v3_EN_B sc_out sc_logic 1 signal 3 } 
	{ v3_WEN_B sc_out sc_lv 4 signal 3 } 
	{ v3_Din_B sc_out sc_lv 32 signal 3 } 
	{ v3_Dout_B sc_in sc_lv 32 signal 3 } 
	{ v3_Clk_B sc_out sc_logic 1 signal 3 } 
	{ v3_Rst_B sc_out sc_logic 1 signal 3 } 
	{ v4_Addr_A sc_out sc_lv 32 signal 4 } 
	{ v4_EN_A sc_out sc_logic 1 signal 4 } 
	{ v4_WEN_A sc_out sc_lv 4 signal 4 } 
	{ v4_Din_A sc_out sc_lv 32 signal 4 } 
	{ v4_Dout_A sc_in sc_lv 32 signal 4 } 
	{ v4_Clk_A sc_out sc_logic 1 signal 4 } 
	{ v4_Rst_A sc_out sc_logic 1 signal 4 } 
	{ v4_Addr_B sc_out sc_lv 32 signal 4 } 
	{ v4_EN_B sc_out sc_logic 1 signal 4 } 
	{ v4_WEN_B sc_out sc_lv 4 signal 4 } 
	{ v4_Din_B sc_out sc_lv 32 signal 4 } 
	{ v4_Dout_B sc_in sc_lv 32 signal 4 } 
	{ v4_Clk_B sc_out sc_logic 1 signal 4 } 
	{ v4_Rst_B sc_out sc_logic 1 signal 4 } 
	{ s_axi_ctrl_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_ctrl_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_ctrl_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_ctrl_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_ctrl_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_ctrl_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_ctrl_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_ctrl_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "ctrl", "role": "AWADDR" },"address":[{"name":"test_syr2k","role":"start","value":"0","valid_bit":"0"},{"name":"test_syr2k","role":"continue","value":"0","valid_bit":"4"},{"name":"test_syr2k","role":"auto_start","value":"0","valid_bit":"7"},{"name":"v0","role":"data","value":"16"},{"name":"v1","role":"data","value":"24"}] },
	{ "name": "s_axi_ctrl_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWVALID" } },
	{ "name": "s_axi_ctrl_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWREADY" } },
	{ "name": "s_axi_ctrl_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WVALID" } },
	{ "name": "s_axi_ctrl_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WREADY" } },
	{ "name": "s_axi_ctrl_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "WDATA" } },
	{ "name": "s_axi_ctrl_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "ctrl", "role": "WSTRB" } },
	{ "name": "s_axi_ctrl_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "ctrl", "role": "ARADDR" },"address":[{"name":"test_syr2k","role":"start","value":"0","valid_bit":"0"},{"name":"test_syr2k","role":"done","value":"0","valid_bit":"1"},{"name":"test_syr2k","role":"idle","value":"0","valid_bit":"2"},{"name":"test_syr2k","role":"ready","value":"0","valid_bit":"3"},{"name":"test_syr2k","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_ctrl_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARVALID" } },
	{ "name": "s_axi_ctrl_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARREADY" } },
	{ "name": "s_axi_ctrl_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RVALID" } },
	{ "name": "s_axi_ctrl_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RREADY" } },
	{ "name": "s_axi_ctrl_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "RDATA" } },
	{ "name": "s_axi_ctrl_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "RRESP" } },
	{ "name": "s_axi_ctrl_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BVALID" } },
	{ "name": "s_axi_ctrl_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BREADY" } },
	{ "name": "s_axi_ctrl_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "v2_Addr_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Addr_A" }} , 
 	{ "name": "v2_EN_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "EN_A" }} , 
 	{ "name": "v2_WEN_A", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v2", "role": "WEN_A" }} , 
 	{ "name": "v2_Din_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Din_A" }} , 
 	{ "name": "v2_Dout_A", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Dout_A" }} , 
 	{ "name": "v2_Clk_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "Clk_A" }} , 
 	{ "name": "v2_Rst_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "Rst_A" }} , 
 	{ "name": "v2_Addr_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Addr_B" }} , 
 	{ "name": "v2_EN_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "EN_B" }} , 
 	{ "name": "v2_WEN_B", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v2", "role": "WEN_B" }} , 
 	{ "name": "v2_Din_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Din_B" }} , 
 	{ "name": "v2_Dout_B", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v2", "role": "Dout_B" }} , 
 	{ "name": "v2_Clk_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "Clk_B" }} , 
 	{ "name": "v2_Rst_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v2", "role": "Rst_B" }} , 
 	{ "name": "v3_Addr_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Addr_A" }} , 
 	{ "name": "v3_EN_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "EN_A" }} , 
 	{ "name": "v3_WEN_A", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v3", "role": "WEN_A" }} , 
 	{ "name": "v3_Din_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Din_A" }} , 
 	{ "name": "v3_Dout_A", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Dout_A" }} , 
 	{ "name": "v3_Clk_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "Clk_A" }} , 
 	{ "name": "v3_Rst_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "Rst_A" }} , 
 	{ "name": "v3_Addr_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Addr_B" }} , 
 	{ "name": "v3_EN_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "EN_B" }} , 
 	{ "name": "v3_WEN_B", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v3", "role": "WEN_B" }} , 
 	{ "name": "v3_Din_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Din_B" }} , 
 	{ "name": "v3_Dout_B", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v3", "role": "Dout_B" }} , 
 	{ "name": "v3_Clk_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "Clk_B" }} , 
 	{ "name": "v3_Rst_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v3", "role": "Rst_B" }} , 
 	{ "name": "v4_Addr_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Addr_A" }} , 
 	{ "name": "v4_EN_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "EN_A" }} , 
 	{ "name": "v4_WEN_A", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v4", "role": "WEN_A" }} , 
 	{ "name": "v4_Din_A", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Din_A" }} , 
 	{ "name": "v4_Dout_A", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Dout_A" }} , 
 	{ "name": "v4_Clk_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "Clk_A" }} , 
 	{ "name": "v4_Rst_A", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "Rst_A" }} , 
 	{ "name": "v4_Addr_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Addr_B" }} , 
 	{ "name": "v4_EN_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "EN_B" }} , 
 	{ "name": "v4_WEN_B", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "v4", "role": "WEN_B" }} , 
 	{ "name": "v4_Din_B", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Din_B" }} , 
 	{ "name": "v4_Dout_B", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "v4", "role": "Dout_B" }} , 
 	{ "name": "v4_Clk_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "Clk_B" }} , 
 	{ "name": "v4_Rst_B", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "v4", "role": "Rst_B" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4"],
		"CDFG" : "test_syr2k",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "137438953497", "EstimateLatencyMax" : "137438953497",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "v0", "Type" : "None", "Direction" : "I"},
			{"Name" : "v1", "Type" : "None", "Direction" : "I"},
			{"Name" : "v2", "Type" : "Bram", "Direction" : "IO"},
			{"Name" : "v3", "Type" : "Bram", "Direction" : "I"},
			{"Name" : "v4", "Type" : "Bram", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_43_1_VITIS_LOOP_44_2_VITIS_LOOP_45_3", "PipelineType" : "pipeline",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter12", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "PreState" : ["ap_ST_fsm_state1"], "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter12", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "PostState" : ["ap_ST_fsm_state28"]}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctrl_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_7_full_dsp_1_U1", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_4_max_dsp_1_U2", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_4_max_dsp_1_U3", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	test_syr2k {
		v0 {Type I LastRead 0 FirstWrite -1}
		v1 {Type I LastRead 0 FirstWrite -1}
		v2 {Type IO LastRead 2 FirstWrite 26}
		v3 {Type I LastRead 3 FirstWrite -1}
		v4 {Type I LastRead 3 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "137438953497", "Max" : "137438953497"}
	, {"Name" : "Interval", "Min" : "26", "Max" : "26"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	v2 { bram {  { v2_Addr_A MemPortADDR2 1 32 }  { v2_EN_A MemPortCE2 1 1 }  { v2_WEN_A MemPortWE2 1 4 }  { v2_Din_A MemPortDIN2 1 32 }  { v2_Dout_A MemPortDOUT2 0 32 }  { v2_Clk_A mem_clk 1 1 }  { v2_Rst_A mem_rst 1 1 }  { v2_Addr_B MemPortADDR2 1 32 }  { v2_EN_B MemPortCE2 1 1 }  { v2_WEN_B MemPortWE2 1 4 }  { v2_Din_B MemPortDIN2 1 32 }  { v2_Dout_B MemPortDOUT2 0 32 }  { v2_Clk_B mem_clk 1 1 }  { v2_Rst_B mem_rst 1 1 } } }
	v3 { bram {  { v3_Addr_A MemPortADDR2 1 32 }  { v3_EN_A MemPortCE2 1 1 }  { v3_WEN_A MemPortWE2 1 4 }  { v3_Din_A MemPortDIN2 1 32 }  { v3_Dout_A MemPortDOUT2 0 32 }  { v3_Clk_A mem_clk 1 1 }  { v3_Rst_A mem_rst 1 1 }  { v3_Addr_B MemPortADDR2 1 32 }  { v3_EN_B MemPortCE2 1 1 }  { v3_WEN_B MemPortWE2 1 4 }  { v3_Din_B MemPortDIN2 1 32 }  { v3_Dout_B MemPortDOUT2 0 32 }  { v3_Clk_B mem_clk 1 1 }  { v3_Rst_B mem_rst 1 1 } } }
	v4 { bram {  { v4_Addr_A MemPortADDR2 1 32 }  { v4_EN_A MemPortCE2 1 1 }  { v4_WEN_A MemPortWE2 1 4 }  { v4_Din_A MemPortDIN2 1 32 }  { v4_Dout_A MemPortDOUT2 0 32 }  { v4_Clk_A mem_clk 1 1 }  { v4_Rst_A mem_rst 1 1 }  { v4_Addr_B MemPortADDR2 1 32 }  { v4_EN_B MemPortCE2 1 1 }  { v4_WEN_B MemPortWE2 1 4 }  { v4_Din_B MemPortDIN2 1 32 }  { v4_Dout_B MemPortDOUT2 0 32 }  { v4_Clk_B mem_clk 1 1 }  { v4_Rst_B mem_rst 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
