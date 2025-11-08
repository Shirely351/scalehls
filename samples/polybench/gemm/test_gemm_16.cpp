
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

void test_gemm(
  float v0,
  float v1,
  float v2[32][32],
  float v3[32][32],
  float v4[32][32]
) {	// L2
  for (int v5 = 0; v5 < 32; v5 += 1) {	// L3
    for (int v6 = 0; v6 < 32; v6 += 1) {	// L4
      float v7 = v4[v5][v6];	// L5
      float v8 = v7 * v1;	// L6
      v4[v5][v6] = v8;	// L7
    }
  }
  for (int v9 = 0; v9 < 8; v9 += 1) {	// L10
    for (int v10 = 0; v10 < 32; v10 += 1) {	// L11
      for (int v11 = 0; v11 < 32; v11 += 1) {	// L12
        float v12 = v4[v10][v11];	// L13
        float v13 = v2[v10][(v9 * 4)];	// L14
        float v14 = v3[(v9 * 4)][v11];	// L15
        float v15 = v13 * v14;	// L16
        float v16 = v0 * v15;	// L17
        float v17 = v12 + v16;	// L18
        v4[v10][v11] = v17;	// L19
        float v18 = v4[v10][v11];	// L20
        float v19 = v2[v10][((v9 * 4) + 1)];	// L21
        float v20 = v3[((v9 * 4) + 1)][v11];	// L22
        float v21 = v19 * v20;	// L23
        float v22 = v0 * v21;	// L24
        float v23 = v18 + v22;	// L25
        v4[v10][v11] = v23;	// L26
        float v24 = v4[v10][v11];	// L27
        float v25 = v2[v10][((v9 * 4) + 2)];	// L28
        float v26 = v3[((v9 * 4) + 2)][v11];	// L29
        float v27 = v25 * v26;	// L30
        float v28 = v0 * v27;	// L31
        float v29 = v24 + v28;	// L32
        v4[v10][v11] = v29;	// L33
        float v30 = v4[v10][v11];	// L34
        float v31 = v2[v10][((v9 * 4) + 3)];	// L35
        float v32 = v3[((v9 * 4) + 3)][v11];	// L36
        float v33 = v31 * v32;	// L37
        float v34 = v0 * v33;	// L38
        float v35 = v30 + v34;	// L39
        v4[v10][v11] = v35;	// L40
      }
    }
  }
}

