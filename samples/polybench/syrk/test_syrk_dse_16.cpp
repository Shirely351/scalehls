
//===------------------------------------------------------------*- C++ -*-===//
//
// Automatically generated file for High-level Synthesis (HLS).
//
//===----------------------------------------------------------------------===//

#include <algorithm>
#include <ap_axi_sdata.h>
#include <ap_fixed.h>
#include <ap_int.h>
#include <hls_math.h>
#include <hls_stream.h>
#include <math.h>
#include <stdint.h>
#include <string.h>

using namespace std;

/// This is top function.
/// Latency=530, interval=530
/// DSP=4, BRAM=0
void test_syrk(
  float v0,
  float v1,
  float v2[16][16],
  float v3[16][16]
) {	// L4, [0,530)
  #pragma HLS interface s_axilite port=return bundle=ctrl
  #pragma HLS interface s_axilite port=v0 bundle=ctrl
  #pragma HLS interface s_axilite port=v1 bundle=ctrl
  #pragma HLS interface bram port=v2
  #pragma HLS interface bram port=v3

  #pragma HLS resource variable=v2 core=ram_s2p_bram

  #pragma HLS resource variable=v3 core=ram_s2p_bram

  for (int v4 = 0; v4 < 16; v4 += 1) {	// L5, [0,528), iterCycle=16, II=2
    for (int v5 = 0; v5 < 16; v5 += 1) {	// L6, [0,48), iterCycle=16, II=2
      #pragma HLS pipeline II=2
      if ((v4 - v5) >= 0) {	// L7, [0,16)
        float v6 = v2[v4][v5];	// L8, [8,10)
        float v7 = v3[v4][15];	// L9, [0,2)
        float v8 = v0 * v7;	// L10, [2,6)
        float v9 = v3[v5][15];	// L11, [4,6)
        float v10 = v8 * v9;	// L12, [6,10)
        float v11 = v6 + v10;	// L13, [10,15)
        v2[v4][v5] = v11;	// L14, [15,16)
      }
    }
  }
}

