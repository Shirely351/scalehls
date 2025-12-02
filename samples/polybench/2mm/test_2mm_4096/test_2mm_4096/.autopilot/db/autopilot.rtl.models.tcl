set SynModuleInfo {
  {SRCNAME test_2mm_Pipeline_VITIS_LOOP_58_1_VITIS_LOOP_59_2_VITIS_LOOP_60_3 MODELNAME test_2mm_Pipeline_VITIS_LOOP_58_1_VITIS_LOOP_59_2_VITIS_LOOP_60_3 RTLNAME test_2mm_test_2mm_Pipeline_VITIS_LOOP_58_1_VITIS_LOOP_59_2_VITIS_LOOP_60_3
    SUBMODULES {
      {MODELNAME test_2mm_fadd_32ns_32ns_32_7_full_dsp_1 RTLNAME test_2mm_fadd_32ns_32ns_32_7_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME test_2mm_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME test_2mm_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME test_2mm_flow_control_loop_pipe_sequential_init RTLNAME test_2mm_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME test_2mm_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME test_2mm_Pipeline_VITIS_LOOP_993_4_VITIS_LOOP_994_5_VITIS_LOOP_995_6 MODELNAME test_2mm_Pipeline_VITIS_LOOP_993_4_VITIS_LOOP_994_5_VITIS_LOOP_995_6 RTLNAME test_2mm_test_2mm_Pipeline_VITIS_LOOP_993_4_VITIS_LOOP_994_5_VITIS_LOOP_995_6
    SUBMODULES {
      {MODELNAME test_2mm_mux_42_32_1_1 RTLNAME test_2mm_mux_42_32_1_1 BINDTYPE op TYPE mux IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME test_2mm MODELNAME test_2mm RTLNAME test_2mm IS_TOP 1
    SUBMODULES {
      {MODELNAME test_2mm_v6_RAM_S2P_BRAM_1R1W RTLNAME test_2mm_v6_RAM_S2P_BRAM_1R1W BINDTYPE storage TYPE ram_s2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME test_2mm_ctrl_s_axi RTLNAME test_2mm_ctrl_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
