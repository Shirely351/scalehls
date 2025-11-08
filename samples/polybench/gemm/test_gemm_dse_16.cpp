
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
/// Latency=51, interval=51
/// DSP=34, BRAM=0
void test_gemm(
  float v0,
  float v1,
  float v2[16][16],
  float v3[16][16],
  float v4[16][16]
) {	// L4, [0,51)
  #pragma HLS interface s_axilite port=return bundle=ctrl
  #pragma HLS interface s_axilite port=v0 bundle=ctrl
  #pragma HLS interface s_axilite port=v1 bundle=ctrl
  #pragma HLS interface bram port=v2
  #pragma HLS interface bram port=v3
  #pragma HLS interface bram port=v4

  #pragma HLS array_partition variable=v2 cyclic factor=8 dim=2
  #pragma HLS resource variable=v2 core=ram_s2p_bram

  #pragma HLS resource variable=v3 core=ram_s2p_bram

  #pragma HLS array_partition variable=v4 cyclic factor=8 dim=2
  #pragma HLS resource variable=v4 core=ram_s2p_bram

  for (int v5 = 0; v5 < 16; v5 += 1) {	// L5, [0,49), iterCycle=16, II=1
    for (int v6 = 0; v6 < 2; v6 += 1) {	// L6, [0,19), iterCycle=16, II=1
      #pragma HLS pipeline II=1
      float v7 = v2[v5][(v6 * 8)];	// L7, [8,10)
      float v8 = v2[v5][((v6 * 8) + 1)];	// L8, [8,10)
      float v9 = v2[v5][((v6 * 8) + 2)];	// L9, [8,10)
      float v10 = v2[v5][((v6 * 8) + 3)];	// L10, [8,10)
      float v11 = v2[v5][((v6 * 8) + 4)];	// L11, [8,10)
      float v12 = v2[v5][((v6 * 8) + 5)];	// L12, [8,10)
      float v13 = v2[v5][((v6 * 8) + 6)];	// L13, [8,10)
      float v14 = v2[v5][((v6 * 8) + 7)];	// L14, [8,10)
      float v15 = v3[v5][15];	// L15, [0,2)
      float v16 = v0 * v15;	// L16, [2,6)
      float v17 = v4[15][(v6 * 8)];	// L17, [4,6)
      float v18 = v16 * v17;	// L18, [6,10)
      float v19 = v7 + v18;	// L19, [10,15)
      v2[v5][(v6 * 8)] = v19;	// L20, [15,16)
      float v20 = v4[15][((v6 * 8) + 1)];	// L21, [4,6)
      float v21 = v16 * v20;	// L22, [6,10)
      float v22 = v8 + v21;	// L23, [10,15)
      v2[v5][((v6 * 8) + 1)] = v22;	// L24, [15,16)
      float v23 = v4[15][((v6 * 8) + 2)];	// L25, [4,6)
      float v24 = v16 * v23;	// L26, [6,10)
      float v25 = v9 + v24;	// L27, [10,15)
      v2[v5][((v6 * 8) + 2)] = v25;	// L28, [15,16)
      float v26 = v4[15][((v6 * 8) + 3)];	// L29, [4,6)
      float v27 = v16 * v26;	// L30, [6,10)
      float v28 = v10 + v27;	// L31, [10,15)
      v2[v5][((v6 * 8) + 3)] = v28;	// L32, [15,16)
      float v29 = v4[15][((v6 * 8) + 4)];	// L33, [4,6)
      float v30 = v16 * v29;	// L34, [6,10)
      float v31 = v11 + v30;	// L35, [10,15)
      v2[v5][((v6 * 8) + 4)] = v31;	// L36, [15,16)
      float v32 = v4[15][((v6 * 8) + 5)];	// L37, [4,6)
      float v33 = v16 * v32;	// L38, [6,10)
      float v34 = v12 + v33;	// L39, [10,15)
      v2[v5][((v6 * 8) + 5)] = v34;	// L40, [15,16)
      float v35 = v4[15][((v6 * 8) + 6)];	// L41, [4,6)
      float v36 = v16 * v35;	// L42, [6,10)
      float v37 = v13 + v36;	// L43, [10,15)
      v2[v5][((v6 * 8) + 6)] = v37;	// L44, [15,16)
      float v38 = v4[15][((v6 * 8) + 7)];	// L45, [4,6)
      float v39 = v16 * v38;	// L46, [6,10)
      float v40 = v14 + v39;	// L47, [10,15)
      v2[v5][((v6 * 8) + 7)] = v40;	// L48, [15,16)
    }
  }
}

