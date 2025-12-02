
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
/// Latency=137438953490, interval=137438953490
/// DSP=8, BRAM=0
void test_syrk(
  float v0,
  float v1,
  float v2[4096][4096],
  float v3[4096][4096]
) {	// L5, [0,137438953490)
  #pragma HLS interface s_axilite port=return bundle=ctrl
  #pragma HLS interface s_axilite port=v0 bundle=ctrl
  #pragma HLS interface s_axilite port=v1 bundle=ctrl
  #pragma HLS interface bram port=v2
  #pragma HLS interface bram port=v3

  #pragma HLS resource variable=v2 core=ram_s2p_bram

  #pragma HLS resource variable=v3 core=ram_s2p_bram

  for (int v4 = 0; v4 < 4096; v4 += 1) {	// L6, [0,137438953488), iterCycle=16, II=2
    for (int v5 = 0; v5 < 4096; v5 += 1) {	// L7, [0,33554448), iterCycle=16, II=2
      for (int v6 = 0; v6 < 4096; v6 += 1) {	// L8, [0,8208), iterCycle=16, II=2
        #pragma HLS pipeline II=2
        if ((v5 - v6) >= 0) {	// L9, [0,16)
          float v7 = v2[v5][v6];	// L10, [8,10)
          float v8 = v7 * v1;	// L11, [10,14)
          if (v4 == 0) {	// L12, [14,16)
            v2[v5][v6] = v8;	// L13, [14,15)
          }
          float v9 = v3[v5][v4];	// L15, [0,2)
          float v10 = v0 * v9;	// L16, [2,6)
          float v11 = v3[v6][v4];	// L17, [4,6)
          float v12 = v10 * v11;	// L18, [6,10)
          float v13 = v2[v5][v6];	// L19, [8,10)
          float v14 = v13 + v12;	// L20, [10,15)
          v2[v5][v6] = v14;	// L21, [15,16)
        }
      }
    }
  }
}

