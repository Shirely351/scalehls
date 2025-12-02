#!/usr/bin/env bash
# filepath: /home/yuyes/workdir/pom/scalehls/run_dse_and_synth.sh

# set -euo pipefail

# ===================== 配置参数 =====================
export PATH=$PATH:$PWD/build/bin:$PWD/polygeist/build/bin
export LD_PRELOAD=/lib/x86_64-linux-gnu/libudev.so.1

ROOT_DIR="$(cd "$(dirname "$0")" &>/dev/null && pwd)"

# Benchmark 列表
KERNELS=(2mm 3mm gemm bicg gesummv syrk syr2k trmm)
# KERNELS=(2mm 3mm)  # 测试时用少量 kernel

# 数据规模
# SIZES=(32 64 128 256 512 1024 2048 4096 8192)
SIZES=(4096)
# SIZES=(32 64)  # 测试时用小规模

# Vitis HLS 并行综合数量
MAX_PARALLEL=4

# FPGA 配置
FPGA_PART="xc7a100t-csg324-1"  # 与您的 tcl-gen.sh 一致
CLOCK_PERIOD=10

# ===================== 函数定义 =====================

# 1. DSE 生成 HLS C++ 代码
run_dse() {
    local kernel=$1
    local size=$2
    
    echo ""
    echo "=========================================="
    echo ">>> [DSE] Processing ${kernel} with size ${size}"
    echo "=========================================="
    
    cd "${ROOT_DIR}/samples/polybench/${kernel}"
    
    # Step 1: C -> MLIR
    if [ ! -f "test_${kernel}_${size}.mlir" ]; then
        echo "  [1/3] Generating MLIR from C..."
        mlir-clang "test_${kernel}.c" \
            -function="test_${kernel}" \
            -S -memref-fullrank -raise-scf-to-affine \
            > "test_${kernel}_${size}.mlir"
    else
        echo "  [1/3] MLIR already exists, skipping..."
    fi
    
    # Step 2: DSE optimization
    echo "  [2/3] Running DSE optimization..."
    scalehls-opt "test_${kernel}_${size}.mlir" \
        -scalehls-dse-pipeline="top-func=test_${kernel} target-spec=../config.json" \
        | scalehls-translate -emit-hlscpp > "test_${kernel}_${size}.cpp"
    
    # Step 3: 检查生成的文件
    if [ -f "test_${kernel}_${size}.cpp" ]; then
        echo "  [3/3] ✓ DSE completed: test_${kernel}_${size}.cpp"
    else
        echo "  [3/3] ✗ DSE failed!"
        cd "${ROOT_DIR}"
        return 1
    fi
    
    cd "${ROOT_DIR}"
}

# 2. 生成 Vitis HLS TCL 脚本（参考您的 tcl-gen.sh）
generate_tcl() {
    local kernel=$1
    local size=$2
    local kernel_dir="${ROOT_DIR}/samples/polybench/${kernel}"
    local script_name="script_${size}.tcl"
    
    echo "  Generating TCL script: ${script_name}"
    
    # 与您的 tcl-gen.sh 格式一致
    cat > "${kernel_dir}/${script_name}" <<EOL
open_project -reset "test_${kernel}_${size}"
set_top test_${kernel}
add_files test_${kernel}_${size}.cpp
open_solution "test_${kernel}_${size}"
set_part {${FPGA_PART}}
create_clock -period ${CLOCK_PERIOD} -name default
csynth_design
close_project
exit
EOL
    
    echo "  ✓ TCL script generated: ${kernel_dir}/${script_name}"
}

# 3. 运行 Vitis HLS 综合
run_vitis_hls() {
    local kernel=$1
    local size=$2
    local kernel_dir="${ROOT_DIR}/samples/polybench/${kernel}"
    local script_name="script_${size}.tcl"
    local log_file="vitis_hls_${size}.log"
    
    echo ""
    echo "=========================================="
    echo ">>> [Vitis HLS] Synthesizing ${kernel} size ${size}"
    echo "=========================================="
    
    cd "${kernel_dir}"
    
    # 检查 C++ 源文件是否存在
    if [ ! -f "test_${kernel}_${size}.cpp" ]; then
        echo "  ✗ Source file not found: test_${kernel}_${size}.cpp"
        cd "${ROOT_DIR}"
        return 1
    fi
    
    # 运行 Vitis HLS
    echo "  Running Vitis HLS (log: ${log_file})..."
    vitis_hls -f "${script_name}" > "${log_file}" 2>&1
    local exit_code=$?
    
    # 检查综合结果
    if [ ${exit_code} -eq 0 ]; then
        echo "  ✓ Vitis HLS completed successfully"
    else
        echo "  ✗ Vitis HLS failed with exit code ${exit_code}"
        echo "  Check log: ${kernel_dir}/${log_file}"
    fi
    
    # 检查报告文件
    local rpt_file="test_${kernel}_${size}/test_${kernel}_${size}/syn/report/csynth.rpt"
    if [ -f "${rpt_file}" ]; then
        echo "  ✓ Synthesis report: ${rpt_file}"
        
        # 提取关键指标
        echo ""
        echo "  === Timing Summary ==="
        grep -A 3 "== Timing ==" "${rpt_file}" 2>/dev/null || echo "  (Timing info not found)"
        
        echo ""
        echo "  === Latency Summary ==="
        grep -A 5 "== Latency" "${rpt_file}" 2>/dev/null || echo "  (Latency info not found)"
        
        echo ""
        echo "  === Utilization Summary ==="
        grep -A 8 "== Utilization Estimates" "${rpt_file}" 2>/dev/null || echo "  (Utilization info not found)"
    else
        echo "  ✗ Synthesis report not found!"
    fi
    
    cd "${ROOT_DIR}"
}

# 4. 生成 TCL 脚本（批量）
generate_all_tcl() {
    echo ""
    echo "=========================================="
    echo ">>> Generating Vitis HLS TCL scripts..."
    echo "=========================================="
    
    local total=0
    for kernel in "${KERNELS[@]}"; do
        for size in "${SIZES[@]}"; do
            generate_tcl "${kernel}" "${size}"
            ((total++))
        done
    done
    
    echo ""
    echo "✓ Generated ${total} TCL scripts"
}

# 5. 运行所有 Vitis HLS 综合（并行）
run_all_vitis_hls() {
    echo ""
    echo "=========================================="
    echo ">>> Running Vitis HLS synthesis (parallel: ${MAX_PARALLEL})"
    echo "=========================================="
    
    local total=0
    local start_time=$(date +"%s")
    
    for kernel in "${KERNELS[@]}"; do
        for size in "${SIZES[@]}"; do
            # 后台运行
            run_vitis_hls "${kernel}" "${size}" &
            ((total++))
            
            # 控制并行数量
            while (( $(jobs -r | wc -l) >= MAX_PARALLEL )); do
                sleep 1
            done
        done
    done
    
    # 等待所有任务完成
    echo ""
    echo "Waiting for all synthesis jobs to complete..."
    wait
    
    local end_time=$(date +"%s")
    local elapsed=$((end_time - start_time))
    
    echo ""
    echo "✓ All ${total} synthesis jobs completed in ${elapsed} seconds"
}

# 6. 提取综合报告
# 6. 提取综合报告（使用 XML 格式，参考 results-gen.sh）
extract_reports() {
    echo ""
    echo "=========================================="
    echo ">>> Extracting synthesis reports..."
    echo "=========================================="
    
    local summary_file="${ROOT_DIR}/synthesis_summary.csv"
    
    # CSV 表头
    echo "Kernel,Size,Latency_BestCase,Latency_AvgCase,Latency_WorstCase,Acceleration,DSP,DSP_util,BRAM,BRAM_util,FF,FF_util,LUT,LUT_util,II,Clock_Period,Status" > "${summary_file}"
    
    # Baseline latency（如果有的话，用于计算加速比）
    declare -A baseline_latency
    baseline_latency["2mm",4096]=2199241375746
    baseline_latency["3mm",4096]=2886369042435
    baseline_latency["gemm",4096]=1237118361601
    baseline_latency["bicg",4096]=234889217
    baseline_latency["gesummv",4096]=234934273
    baseline_latency["syrk",4096]=0  # 没有 baseline 时设为 0
    baseline_latency["syr2k",4096]=0
    baseline_latency["trmm",4096]=0
    
    for kernel in "${KERNELS[@]}"; do
        for size in "${SIZES[@]}"; do
            local kernel_dir="${ROOT_DIR}/samples/polybench/${kernel}"
            local xml_file="${kernel_dir}/test_${kernel}_${size}/test_${kernel}_${size}/syn/report/csynth.xml"
            
            echo "  Processing: ${kernel} size ${size}"
            
            if [ -f "${xml_file}" ]; then
                echo "    Found XML report: ${xml_file}"
                
                # ===== 使用 xmlstarlet 提取数据 =====
                
                # 1. 延迟信息
                local best_latency=$(xmlstarlet sel -t -v "/profile/PerformanceEstimates/SummaryOfOverallLatency/Best-caseLatency" "${xml_file}" 2>/dev/null || echo "N/A")
                local avg_latency=$(xmlstarlet sel -t -v "/profile/PerformanceEstimates/SummaryOfOverallLatency/Average-caseLatency" "${xml_file}" 2>/dev/null || echo "N/A")
                local worst_latency=$(xmlstarlet sel -t -v "/profile/PerformanceEstimates/SummaryOfOverallLatency/Worst-caseLatency" "${xml_file}" 2>/dev/null || echo "N/A")
                
                # 2. 计算加速比
                local baseline=${baseline_latency[$kernel,$size]:-0}
                local acceleration="N/A"
                if [ "${baseline}" -gt 0 ] && [ "${best_latency}" != "N/A" ]; then
                    acceleration=$(awk "BEGIN {printf \"%.1f\", $baseline / $best_latency}")
                fi
                
                # 3. DSP 资源
                local dsp_util=$(xmlstarlet sel -t -v "/profile/AreaEstimates/Resources/DSP" "${xml_file}" 2>/dev/null || echo "N/A")
                local dsp_avail=$(xmlstarlet sel -t -v "/profile/AreaEstimates/AvailableResources/DSP" "${xml_file}" 2>/dev/null || echo "240")
                local dsp_percent="N/A"
                if [ "${dsp_util}" != "N/A" ] && [ "${dsp_util}" != "-" ]; then
                    dsp_percent=$(awk "BEGIN {printf \"%.1f%%\", ($dsp_util * 100) / $dsp_avail}")
                fi
                
                # 4. BRAM 资源
                local bram_util=$(xmlstarlet sel -t -v "/profile/AreaEstimates/Resources/BRAM_18K" "${xml_file}" 2>/dev/null || echo "N/A")
                local bram_avail=$(xmlstarlet sel -t -v "/profile/AreaEstimates/AvailableResources/BRAM_18K" "${xml_file}" 2>/dev/null || echo "270")
                local bram_percent="N/A"
                if [ "${bram_util}" != "N/A" ] && [ "${bram_util}" != "-" ]; then
                    bram_percent=$(awk "BEGIN {printf \"%.1f%%\", ($bram_util * 100) / $bram_avail}")
                fi
                
                # 5. FF 资源
                local ff_util=$(xmlstarlet sel -t -v "/profile/AreaEstimates/Resources/FF" "${xml_file}" 2>/dev/null || echo "N/A")
                local ff_avail=$(xmlstarlet sel -t -v "/profile/AreaEstimates/AvailableResources/FF" "${xml_file}" 2>/dev/null || echo "126800")
                local ff_percent="N/A"
                if [ "${ff_util}" != "N/A" ] && [ "${ff_util}" != "-" ]; then
                    ff_percent=$(awk "BEGIN {printf \"%.1f%%\", ($ff_util * 100) / $ff_avail}")
                fi
                
                # 6. LUT 资源
                local lut_util=$(xmlstarlet sel -t -v "/profile/AreaEstimates/Resources/LUT" "${xml_file}" 2>/dev/null || echo "N/A")
                local lut_avail=$(xmlstarlet sel -t -v "/profile/AreaEstimates/AvailableResources/LUT" "${xml_file}" 2>/dev/null || echo "63400")
                local lut_percent="N/A"
                if [ "${lut_util}" != "N/A" ] && [ "${lut_util}" != "-" ]; then
                    lut_percent=$(awk "BEGIN {printf \"%.1f%%\", ($lut_util * 100) / $lut_avail}")
                fi
                
                # 7. II (Initiation Interval)
                local ii=$(xmlstarlet sel -t -v "//PipelineII" "${xml_file}" 2>/dev/null | head -1 || echo "N/A")
                
                # 8. Clock Period
                local clock_period=$(xmlstarlet sel -t -v "/profile/UserAssignments/TargetClockPeriod" "${xml_file}" 2>/dev/null || echo "${CLOCK_PERIOD}")
                
                # 输出调试信息
                echo "    Latency: best=${best_latency}, avg=${avg_latency}, worst=${worst_latency}"
                echo "    Acceleration: ${acceleration}x (baseline=${baseline})"
                echo "    Resources: DSP=${dsp_util}(${dsp_percent}), BRAM=${bram_util}(${bram_percent}), LUT=${lut_util}(${lut_percent}), FF=${ff_util}(${ff_percent})"
                echo "    II: ${ii}, Clock: ${clock_period} ns"
                
                # 写入 CSV
                echo "${kernel},${size},${best_latency},${avg_latency},${worst_latency},${acceleration},${dsp_util},${dsp_percent},${bram_util},${bram_percent},${ff_util},${ff_percent},${lut_util},${lut_percent},${ii},${clock_period},Success" >> "${summary_file}"
                
            else
                echo "    ✗ XML report not found: ${xml_file}"
                echo "${kernel},${size},N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,N/A,NotFound" >> "${summary_file}"
            fi
        done
    done
    
    echo ""
    echo "✓ Summary report saved to: ${summary_file}"
    echo ""
    echo "Preview (first 10 rows):"
    head -n 10 "${summary_file}" | column -t -s','
    
    # ===== 生成统计汇总 =====
    echo ""
    echo "=========================================="
    echo ">>> Summary Statistics"
    echo "=========================================="
    
    local total=$(( $(wc -l < "${summary_file}") - 1 ))
    local success=$(grep -c "Success" "${summary_file}" || echo "0")
    local failed=$(( total - success ))
    
    echo "Total syntheses: ${total}"
    echo "Successful: ${success}"
    echo "Failed: ${failed}"
    
    if [ ${success} -gt 0 ]; then
        echo ""
        echo "Resource Usage (successful syntheses):"
        echo "---------------------------------------"
        
        # 计算平均值
        awk -F',' '
        BEGIN {
            dsp_sum=0; bram_sum=0; lut_sum=0; ff_sum=0; count=0;
            lat_sum=0; accel_sum=0; accel_count=0;
        }
        NR>1 && $17=="Success" {
            if ($7 != "N/A" && $7 ~ /^[0-9]+$/) { dsp_sum += $7; }
            if ($9 != "N/A" && $9 ~ /^[0-9]+$/) { bram_sum += $9; }
            if ($13 != "N/A" && $13 ~ /^[0-9]+$/) { lut_sum += $13; }
            if ($11 != "N/A" && $11 ~ /^[0-9]+$/) { ff_sum += $11; }
            if ($3 != "N/A" && $3 ~ /^[0-9]+$/) { lat_sum += $3; }
            if ($6 != "N/A" && $6 ~ /^[0-9.]+$/) { accel_sum += $6; accel_count++; }
            count++;
        }
        END {
            if (count > 0) {
                printf "  Avg DSP:     %.1f\n", dsp_sum/count;
                printf "  Avg BRAM:    %.1f\n", bram_sum/count;
                printf "  Avg LUT:     %.1f\n", lut_sum/count;
                printf "  Avg FF:      %.1f\n", ff_sum/count;
                printf "  Avg Latency: %.0f cycles\n", lat_sum/count;
                if (accel_count > 0) {
                    printf "  Avg Acceleration: %.1fx\n", accel_sum/accel_count;
                }
            }
        }
        ' "${summary_file}"
        
        echo ""
        echo "Top Accelerations:"
        echo "---------------------------------------"
        grep "Success" "${summary_file}" | \
            awk -F',' '$6 != "N/A" {print $1, $2, $6}' | \
            sort -t' ' -k3 -rn | \
            head -5 | \
            awk '{printf "  %s (size %s): %.1fx\n", $1, $2, $3}'
    fi
    
    echo ""
    echo "=========================================="
    echo "Full report saved to: ${summary_file}"
    echo "=========================================="
}

# 7. 主流程
main() {
    local start_time=$(date +"%s")
    
    echo "========================================"
    echo ">>> ScaleHLS DSE + Vitis HLS Pipeline"
    echo "========================================"
    echo "Kernels: ${KERNELS[*]}"
    echo "Sizes: ${SIZES[*]}"
    echo "FPGA Part: ${FPGA_PART}"
    echo "Clock Period: ${CLOCK_PERIOD} ns"
    echo "Max Parallel: ${MAX_PARALLEL}"
    echo ""
    
    # 选择执行模式
    case "${1:-all}" in
        dse)
            echo ">>> Mode: DSE only"
            for kernel in "${KERNELS[@]}"; do
                for size in "${SIZES[@]}"; do
                    run_dse "${kernel}" "${size}"
                done
            done
            ;;
        
        tcl)
            echo ">>> Mode: Generate TCL scripts only"
            generate_all_tcl
            ;;
        
        synth)
            echo ">>> Mode: Vitis HLS synthesis only"
            generate_all_tcl
            run_all_vitis_hls
            extract_reports
            ;;
        report)
            echo ">>> Mode: Extract reports only"
            extract_reports
            ;;
        all)
            echo ">>> Mode: Full pipeline (DSE + TCL + Synthesis)"
            
            # Stage 1: DSE
            echo ""
            echo "=========================================="
            echo ">>> Stage 1/4: Running DSE"
            echo "=========================================="
            for kernel in "${KERNELS[@]}"; do
                for size in "${SIZES[@]}"; do
                    run_dse "${kernel}" "${size}"
                done
            done
            
            # Stage 2: Generate TCL
            echo ""
            echo "=========================================="
            echo ">>> Stage 2/4: Generating TCL scripts"
            echo "=========================================="
            generate_all_tcl
            
            # Stage 3: Vitis HLS
            echo ""
            echo "=========================================="
            echo ">>> Stage 3/4: Running Vitis HLS"
            echo "=========================================="
            run_all_vitis_hls
            
            # Stage 4: Extract reports
            echo ""
            echo "=========================================="
            echo ">>> Stage 4/4: Extracting reports"
            echo "=========================================="
            extract_reports
            ;;
        
        *)
            echo "Usage: $0 [all|dse|tcl|synth]"
            echo ""
            echo "Modes:"
            echo "  all    - Full pipeline (default)"
            echo "  dse    - Run DSE only"
            echo "  tcl    - Generate TCL scripts only"
            echo "  synth  - Run Vitis HLS synthesis only"
            exit 1
            ;;
    esac
    
    # 完成
    local end_time=$(date +"%s")
    local elapsed=$((end_time - start_time))
    
    echo ""
    echo "========================================"
    echo ">>> Pipeline completed!"
    echo "========================================"
    echo "Total time: ${elapsed} seconds ($((elapsed / 60)) minutes)"
    echo ""
}

# ===================== 执行主流程 =====================
main "$@"