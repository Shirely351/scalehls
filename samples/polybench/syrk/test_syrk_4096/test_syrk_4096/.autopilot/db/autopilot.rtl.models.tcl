set SynModuleInfo {
  {SRCNAME test_syrk MODELNAME test_syrk RTLNAME test_syrk IS_TOP 1
    SUBMODULES {
      {MODELNAME test_syrk_fadd_32ns_32ns_32_7_full_dsp_1 RTLNAME test_syrk_fadd_32ns_32ns_32_7_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME test_syrk_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME test_syrk_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME test_syrk_ctrl_s_axi RTLNAME test_syrk_ctrl_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
