set SynModuleInfo {
  {SRCNAME test_3mm_Pipeline_VITIS_LOOP_65_1_VITIS_LOOP_66_2_VITIS_LOOP_67_3 MODELNAME test_3mm_Pipeline_VITIS_LOOP_65_1_VITIS_LOOP_66_2_VITIS_LOOP_67_3 RTLNAME test_3mm_test_3mm_Pipeline_VITIS_LOOP_65_1_VITIS_LOOP_66_2_VITIS_LOOP_67_3
    SUBMODULES {
      {MODELNAME test_3mm_fadd_32ns_32ns_32_7_full_dsp_1 RTLNAME test_3mm_fadd_32ns_32ns_32_7_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME test_3mm_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME test_3mm_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME test_3mm_flow_control_loop_pipe_sequential_init RTLNAME test_3mm_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME test_3mm_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME test_3mm_Pipeline_VITIS_LOOP_992_4_VITIS_LOOP_993_5_VITIS_LOOP_994_6 MODELNAME test_3mm_Pipeline_VITIS_LOOP_992_4_VITIS_LOOP_993_5_VITIS_LOOP_994_6 RTLNAME test_3mm_test_3mm_Pipeline_VITIS_LOOP_992_4_VITIS_LOOP_993_5_VITIS_LOOP_994_6}
  {SRCNAME test_3mm_Pipeline_VITIS_LOOP_1919_7_VITIS_LOOP_1920_8_VITIS_LOOP_1921_9 MODELNAME test_3mm_Pipeline_VITIS_LOOP_1919_7_VITIS_LOOP_1920_8_VITIS_LOOP_1921_9 RTLNAME test_3mm_test_3mm_Pipeline_VITIS_LOOP_1919_7_VITIS_LOOP_1920_8_VITIS_LOOP_1921_9
    SUBMODULES {
      {MODELNAME test_3mm_mux_83_32_1_1 RTLNAME test_3mm_mux_83_32_1_1 BINDTYPE op TYPE mux IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME test_3mm_mux_21_32_1_1 RTLNAME test_3mm_mux_21_32_1_1 BINDTYPE op TYPE mux IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME test_3mm MODELNAME test_3mm RTLNAME test_3mm IS_TOP 1
    SUBMODULES {
      {MODELNAME test_3mm_ctrl_s_axi RTLNAME test_3mm_ctrl_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
