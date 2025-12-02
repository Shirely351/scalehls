// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_3MM_H
#define XTEST_3MM_H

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
#include "xtest_3mm_hw.h"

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
} XTest_3mm_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_3mm;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_3mm_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_3mm_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_3mm_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_3mm_ReadReg(BaseAddress, RegOffset) \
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
int XTest_3mm_Initialize(XTest_3mm *InstancePtr, u16 DeviceId);
XTest_3mm_Config* XTest_3mm_LookupConfig(u16 DeviceId);
int XTest_3mm_CfgInitialize(XTest_3mm *InstancePtr, XTest_3mm_Config *ConfigPtr);
#else
int XTest_3mm_Initialize(XTest_3mm *InstancePtr, const char* InstanceName);
int XTest_3mm_Release(XTest_3mm *InstancePtr);
#endif

void XTest_3mm_Start(XTest_3mm *InstancePtr);
u32 XTest_3mm_IsDone(XTest_3mm *InstancePtr);
u32 XTest_3mm_IsIdle(XTest_3mm *InstancePtr);
u32 XTest_3mm_IsReady(XTest_3mm *InstancePtr);
void XTest_3mm_EnableAutoRestart(XTest_3mm *InstancePtr);
void XTest_3mm_DisableAutoRestart(XTest_3mm *InstancePtr);


void XTest_3mm_InterruptGlobalEnable(XTest_3mm *InstancePtr);
void XTest_3mm_InterruptGlobalDisable(XTest_3mm *InstancePtr);
void XTest_3mm_InterruptEnable(XTest_3mm *InstancePtr, u32 Mask);
void XTest_3mm_InterruptDisable(XTest_3mm *InstancePtr, u32 Mask);
void XTest_3mm_InterruptClear(XTest_3mm *InstancePtr, u32 Mask);
u32 XTest_3mm_InterruptGetEnabled(XTest_3mm *InstancePtr);
u32 XTest_3mm_InterruptGetStatus(XTest_3mm *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
