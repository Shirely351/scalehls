// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_GEMM_H
#define XTEST_GEMM_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xtest_gemm_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
    u16 DeviceId;
    u64 Ctrl_BaseAddress;
} XTest_gemm_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_gemm;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_gemm_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_gemm_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_gemm_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_gemm_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
int XTest_gemm_Initialize(XTest_gemm *InstancePtr, u16 DeviceId);
XTest_gemm_Config* XTest_gemm_LookupConfig(u16 DeviceId);
int XTest_gemm_CfgInitialize(XTest_gemm *InstancePtr, XTest_gemm_Config *ConfigPtr);
#else
int XTest_gemm_Initialize(XTest_gemm *InstancePtr, const char* InstanceName);
int XTest_gemm_Release(XTest_gemm *InstancePtr);
#endif

void XTest_gemm_Start(XTest_gemm *InstancePtr);
u32 XTest_gemm_IsDone(XTest_gemm *InstancePtr);
u32 XTest_gemm_IsIdle(XTest_gemm *InstancePtr);
u32 XTest_gemm_IsReady(XTest_gemm *InstancePtr);
void XTest_gemm_EnableAutoRestart(XTest_gemm *InstancePtr);
void XTest_gemm_DisableAutoRestart(XTest_gemm *InstancePtr);

void XTest_gemm_Set_v0(XTest_gemm *InstancePtr, u32 Data);
u32 XTest_gemm_Get_v0(XTest_gemm *InstancePtr);
void XTest_gemm_Set_v1(XTest_gemm *InstancePtr, u32 Data);
u32 XTest_gemm_Get_v1(XTest_gemm *InstancePtr);

void XTest_gemm_InterruptGlobalEnable(XTest_gemm *InstancePtr);
void XTest_gemm_InterruptGlobalDisable(XTest_gemm *InstancePtr);
void XTest_gemm_InterruptEnable(XTest_gemm *InstancePtr, u32 Mask);
void XTest_gemm_InterruptDisable(XTest_gemm *InstancePtr, u32 Mask);
void XTest_gemm_InterruptClear(XTest_gemm *InstancePtr, u32 Mask);
u32 XTest_gemm_InterruptGetEnabled(XTest_gemm *InstancePtr);
u32 XTest_gemm_InterruptGetStatus(XTest_gemm *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
