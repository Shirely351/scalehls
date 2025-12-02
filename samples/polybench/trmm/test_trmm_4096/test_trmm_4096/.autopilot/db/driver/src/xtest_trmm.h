// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_TRMM_H
#define XTEST_TRMM_H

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
#include "xtest_trmm_hw.h"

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
} XTest_trmm_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_trmm;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_trmm_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_trmm_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_trmm_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_trmm_ReadReg(BaseAddress, RegOffset) \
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
int XTest_trmm_Initialize(XTest_trmm *InstancePtr, u16 DeviceId);
XTest_trmm_Config* XTest_trmm_LookupConfig(u16 DeviceId);
int XTest_trmm_CfgInitialize(XTest_trmm *InstancePtr, XTest_trmm_Config *ConfigPtr);
#else
int XTest_trmm_Initialize(XTest_trmm *InstancePtr, const char* InstanceName);
int XTest_trmm_Release(XTest_trmm *InstancePtr);
#endif

void XTest_trmm_Start(XTest_trmm *InstancePtr);
u32 XTest_trmm_IsDone(XTest_trmm *InstancePtr);
u32 XTest_trmm_IsIdle(XTest_trmm *InstancePtr);
u32 XTest_trmm_IsReady(XTest_trmm *InstancePtr);
void XTest_trmm_EnableAutoRestart(XTest_trmm *InstancePtr);
void XTest_trmm_DisableAutoRestart(XTest_trmm *InstancePtr);

void XTest_trmm_Set_v0(XTest_trmm *InstancePtr, u32 Data);
u32 XTest_trmm_Get_v0(XTest_trmm *InstancePtr);

void XTest_trmm_InterruptGlobalEnable(XTest_trmm *InstancePtr);
void XTest_trmm_InterruptGlobalDisable(XTest_trmm *InstancePtr);
void XTest_trmm_InterruptEnable(XTest_trmm *InstancePtr, u32 Mask);
void XTest_trmm_InterruptDisable(XTest_trmm *InstancePtr, u32 Mask);
void XTest_trmm_InterruptClear(XTest_trmm *InstancePtr, u32 Mask);
u32 XTest_trmm_InterruptGetEnabled(XTest_trmm *InstancePtr);
u32 XTest_trmm_InterruptGetStatus(XTest_trmm *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
