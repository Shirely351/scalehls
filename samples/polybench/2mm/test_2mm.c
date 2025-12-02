#define N 4096

void test_2mm(float alpha, float beta, float C[N][N], float A[N][N],
              float B[N][N], float D[N][N]) {
  int i, j, k;
  float tmp[N][N];

#pragma scop
  /* D := alpha*A*B*C + beta*D */
  for (i = 0; i < N; i++) {
    for (j = 0; j < N; j++) {
      tmp[i][j] = (float)0.0;
      for (k = 0; k < N; k++) {
        tmp[i][j] += alpha * A[i][k] * B[k][j];
      }
    }
  }
  for (i = 0; i < N; i++) {
    for (j = 0; j < N; j++) {
      D[i][j] *= beta;
      for (k = 0; k < N; k++) {
        D[i][j] += tmp[i][k] * C[k][j];
      }
    }
  }
#pragma endscop
}