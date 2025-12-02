set SynModuleInfo {
  {SRCNAME test_bicg_Pipeline_VITIS_LOOP_54_2 MODELNAME test_bicg_Pipeline_VITIS_LOOP_54_2 RTLNAME test_bicg_test_bicg_Pipeline_VITIS_LOOP_54_2
    SUBMODULES {
      {MODELNAME test_bicg_fadd_32ns_32ns_32_7_full_dsp_1 RTLNAME test_bicg_fadd_32ns_32ns_32_7_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME test_bicg_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME test_bicg_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME test_bicg_flow_control_loop_pipe_sequential_init RTLNAME test_bicg_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME test_bicg_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME test_bicg MODELNAME test_bicg RTLNAME test_bicg IS_TOP 1
    SUBMODULES {
      {MODELNAME test_bicg_ctrl_s_axi RTLNAME test_bicg_ctrl_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
