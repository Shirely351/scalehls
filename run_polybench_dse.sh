#!/usr/bin/env bash
set -euo pipefail
export PATH=$PATH:$PWD/build/bin:$PWD/polygeist/build/bin
ROOT_DIR="$(cd "$(dirname "$0")" &>/dev/null && pwd)"
KERNELS=(gemm bicg gesummv syrk syr2k trmm 2mm 3mm)
SIZES=(4096)
for k in "${KERNELS[@]}"; do
 for s in "${SIZES[@]}"; do
  echo "==> Processing ${k} with size ${s}"
  echo "==> Processing ${k}"
  cd "${ROOT_DIR}/samples/polybench/${k}"
  mlir-clang "test_${k}.c" -function="test_${k}" -S -memref-fullrank -raise-scf-to-affine > "test_${k}_${s}.mlir"
  scalehls-opt "test_${k}_${s}.mlir" -debug-only=scalehls \
    -scalehls-dse-pipeline="top-func=test_${k} target-spec=../config.json" \
    | scalehls-translate -emit-hlscpp > "test_${k}_${s}.cpp"
 done
done

echo "Done."