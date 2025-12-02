#define N 4096

void test_3mm(float E[N][N], float A[N][N], float B[N][N], float F[N][N],
              float C[N][N], float D[N][N], float G[N][N]) {
  int i, j, k;

#pragma scop
  /* E := A*B */
  for (i = 0; i < N; i++) {
    for (j = 0; j < N; j++) {
      E[i][j] = (float)0.0;
      for (k = 0; k < N; k++) {
        E[i][j] += A[i][k] * B[k][j];
      }
    }
  }
  /* F := C*D */
  for (i = 0; i < N; i++) {
    for (j = 0; j < N; j++) {
      F[i][j] = (float)0.0;
      for (k = 0; k < N; k++) {
        F[i][j] += C[i][k] * D[k][j];
      }
    }
  }
  /* G := E*F */
  for (i = 0; i < N; i++) {
    for (j = 0; j < N; j++) {
      G[i][j] = (float)0.0;
      for (k = 0; k < N; k++) {
        G[i][j] += E[i][k] * F[k][j];
      }
    }
  }
#pragma endscop
}