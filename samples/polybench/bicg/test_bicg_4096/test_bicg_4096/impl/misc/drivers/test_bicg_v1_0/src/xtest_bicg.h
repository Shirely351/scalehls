// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_BICG_H
#define XTEST_BICG_H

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
#include "xtest_bicg_hw.h"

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
} XTest_bicg_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_bicg;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_bicg_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_bicg_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_bicg_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_bicg_ReadReg(BaseAddress, RegOffset) \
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
int XTest_bicg_Initialize(XTest_bicg *InstancePtr, u16 DeviceId);
XTest_bicg_Config* XTest_bicg_LookupConfig(u16 DeviceId);
int XTest_bicg_CfgInitialize(XTest_bicg *InstancePtr, XTest_bicg_Config *ConfigPtr);
#else
int XTest_bicg_Initialize(XTest_bicg *InstancePtr, const char* InstanceName);
int XTest_bicg_Release(XTest_bicg *InstancePtr);
#endif

void XTest_bicg_Start(XTest_bicg *InstancePtr);
u32 XTest_bicg_IsDone(XTest_bicg *InstancePtr);
u32 XTest_bicg_IsIdle(XTest_bicg *InstancePtr);
u32 XTest_bicg_IsReady(XTest_bicg *InstancePtr);
void XTest_bicg_EnableAutoRestart(XTest_bicg *InstancePtr);
void XTest_bicg_DisableAutoRestart(XTest_bicg *InstancePtr);


void XTest_bicg_InterruptGlobalEnable(XTest_bicg *InstancePtr);
void XTest_bicg_InterruptGlobalDisable(XTest_bicg *InstancePtr);
void XTest_bicg_InterruptEnable(XTest_bicg *InstancePtr, u32 Mask);
void XTest_bicg_InterruptDisable(XTest_bicg *InstancePtr, u32 Mask);
void XTest_bicg_InterruptClear(XTest_bicg *InstancePtr, u32 Mask);
u32 XTest_bicg_InterruptGetEnabled(XTest_bicg *InstancePtr);
u32 XTest_bicg_InterruptGetStatus(XTest_bicg *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
