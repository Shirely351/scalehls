// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_2MM_H
#define XTEST_2MM_H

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
#include "xtest_2mm_hw.h"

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
} XTest_2mm_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_2mm;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_2mm_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_2mm_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_2mm_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_2mm_ReadReg(BaseAddress, RegOffset) \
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
int XTest_2mm_Initialize(XTest_2mm *InstancePtr, u16 DeviceId);
XTest_2mm_Config* XTest_2mm_LookupConfig(u16 DeviceId);
int XTest_2mm_CfgInitialize(XTest_2mm *InstancePtr, XTest_2mm_Config *ConfigPtr);
#else
int XTest_2mm_Initialize(XTest_2mm *InstancePtr, const char* InstanceName);
int XTest_2mm_Release(XTest_2mm *InstancePtr);
#endif

void XTest_2mm_Start(XTest_2mm *InstancePtr);
u32 XTest_2mm_IsDone(XTest_2mm *InstancePtr);
u32 XTest_2mm_IsIdle(XTest_2mm *InstancePtr);
u32 XTest_2mm_IsReady(XTest_2mm *InstancePtr);
void XTest_2mm_EnableAutoRestart(XTest_2mm *InstancePtr);
void XTest_2mm_DisableAutoRestart(XTest_2mm *InstancePtr);

void XTest_2mm_Set_v0(XTest_2mm *InstancePtr, u32 Data);
u32 XTest_2mm_Get_v0(XTest_2mm *InstancePtr);
void XTest_2mm_Set_v1(XTest_2mm *InstancePtr, u32 Data);
u32 XTest_2mm_Get_v1(XTest_2mm *InstancePtr);

void XTest_2mm_InterruptGlobalEnable(XTest_2mm *InstancePtr);
void XTest_2mm_InterruptGlobalDisable(XTest_2mm *InstancePtr);
void XTest_2mm_InterruptEnable(XTest_2mm *InstancePtr, u32 Mask);
void XTest_2mm_InterruptDisable(XTest_2mm *InstancePtr, u32 Mask);
void XTest_2mm_InterruptClear(XTest_2mm *InstancePtr, u32 Mask);
u32 XTest_2mm_InterruptGetEnabled(XTest_2mm *InstancePtr);
u32 XTest_2mm_InterruptGetStatus(XTest_2mm *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
