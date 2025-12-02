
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
/// Latency=137438953496, interval=137438953496
/// DSP=8, BRAM=0
void test_syr2k(
  float v0,
  float v1,
  float v2[4096][4096],
  float v3[4096][4096],
  float v4[4096][4096]
) {	// L5, [0,137438953496)
  #pragma HLS interface s_axilite port=return bundle=ctrl
  #pragma HLS interface s_axilite port=v0 bundle=ctrl
  #pragma HLS interface s_axilite port=v1 bundle=ctrl
  #pragma HLS interface bram port=v2
  #pragma HLS interface bram port=v3
  #pragma HLS interface bram port=v4

  #pragma HLS resource variable=v2 core=ram_s2p_bram

  #pragma HLS resource variable=v3 core=ram_s2p_bram

  #pragma HLS resource variable=v4 core=ram_s2p_bram

  for (int v5 = 0; v5 < 4096; v5 += 1) {	// L6, [0,137438953494), iterCycle=22, II=2
    for (int v6 = 0; v6 < 4096; v6 += 1) {	// L7, [0,33554454), iterCycle=22, II=2
      for (int v7 = 0; v7 < 4096; v7 += 1) {	// L8, [0,8214), iterCycle=22, II=2
        #pragma HLS pipeline II=2
        if ((v6 - v7) >= 0) {	// L9, [0,22)
          float v8 = v2[v6][v7];	// L10, [14,16)
          float v9 = v8 * v1;	// L11, [16,20)
          if (v5 == 0) {	// L12, [20,22)
            v2[v6][v7] = v9;	// L13, [20,21)
          }
          float v10 = v3[v6][v5];	// L15, [0,2)
          float v11 = v4[v7][v5];	// L16, [0,2)
          float v12 = v10 * v11;	// L17, [3,7)
          float v13 = v4[v6][v5];	// L18, [1,3)
          float v14 = v3[v7][v5];	// L19, [1,3)
          float v15 = v13 * v14;	// L20, [3,7)
          float v16 = v12 + v15;	// L21, [7,12)
          float v17 = v0 * v16;	// L22, [12,16)
          float v18 = v2[v6][v7];	// L23, [14,16)
          float v19 = v18 + v17;	// L24, [16,21)
          v2[v6][v7] = v19;	// L25, [21,22)
        }
      }
    }
  }
}

