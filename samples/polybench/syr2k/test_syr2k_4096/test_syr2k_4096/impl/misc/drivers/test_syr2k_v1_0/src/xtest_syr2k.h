// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_SYR2K_H
#define XTEST_SYR2K_H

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
#include "xtest_syr2k_hw.h"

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
} XTest_syr2k_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_syr2k;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_syr2k_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_syr2k_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_syr2k_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_syr2k_ReadReg(BaseAddress, RegOffset) \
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
int XTest_syr2k_Initialize(XTest_syr2k *InstancePtr, u16 DeviceId);
XTest_syr2k_Config* XTest_syr2k_LookupConfig(u16 DeviceId);
int XTest_syr2k_CfgInitialize(XTest_syr2k *InstancePtr, XTest_syr2k_Config *ConfigPtr);
#else
int XTest_syr2k_Initialize(XTest_syr2k *InstancePtr, const char* InstanceName);
int XTest_syr2k_Release(XTest_syr2k *InstancePtr);
#endif

void XTest_syr2k_Start(XTest_syr2k *InstancePtr);
u32 XTest_syr2k_IsDone(XTest_syr2k *InstancePtr);
u32 XTest_syr2k_IsIdle(XTest_syr2k *InstancePtr);
u32 XTest_syr2k_IsReady(XTest_syr2k *InstancePtr);
void XTest_syr2k_EnableAutoRestart(XTest_syr2k *InstancePtr);
void XTest_syr2k_DisableAutoRestart(XTest_syr2k *InstancePtr);

void XTest_syr2k_Set_v0(XTest_syr2k *InstancePtr, u32 Data);
u32 XTest_syr2k_Get_v0(XTest_syr2k *InstancePtr);
void XTest_syr2k_Set_v1(XTest_syr2k *InstancePtr, u32 Data);
u32 XTest_syr2k_Get_v1(XTest_syr2k *InstancePtr);

void XTest_syr2k_InterruptGlobalEnable(XTest_syr2k *InstancePtr);
void XTest_syr2k_InterruptGlobalDisable(XTest_syr2k *InstancePtr);
void XTest_syr2k_InterruptEnable(XTest_syr2k *InstancePtr, u32 Mask);
void XTest_syr2k_InterruptDisable(XTest_syr2k *InstancePtr, u32 Mask);
void XTest_syr2k_InterruptClear(XTest_syr2k *InstancePtr, u32 Mask);
u32 XTest_syr2k_InterruptGetEnabled(XTest_syr2k *InstancePtr);
u32 XTest_syr2k_InterruptGetStatus(XTest_syr2k *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
