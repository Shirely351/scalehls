// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XTEST_SYRK_H
#define XTEST_SYRK_H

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
#include "xtest_syrk_hw.h"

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
} XTest_syrk_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XTest_syrk;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XTest_syrk_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XTest_syrk_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XTest_syrk_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XTest_syrk_ReadReg(BaseAddress, RegOffset) \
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
int XTest_syrk_Initialize(XTest_syrk *InstancePtr, u16 DeviceId);
XTest_syrk_Config* XTest_syrk_LookupConfig(u16 DeviceId);
int XTest_syrk_CfgInitialize(XTest_syrk *InstancePtr, XTest_syrk_Config *ConfigPtr);
#else
int XTest_syrk_Initialize(XTest_syrk *InstancePtr, const char* InstanceName);
int XTest_syrk_Release(XTest_syrk *InstancePtr);
#endif

void XTest_syrk_Start(XTest_syrk *InstancePtr);
u32 XTest_syrk_IsDone(XTest_syrk *InstancePtr);
u32 XTest_syrk_IsIdle(XTest_syrk *InstancePtr);
u32 XTest_syrk_IsReady(XTest_syrk *InstancePtr);
void XTest_syrk_EnableAutoRestart(XTest_syrk *InstancePtr);
void XTest_syrk_DisableAutoRestart(XTest_syrk *InstancePtr);

void XTest_syrk_Set_v0(XTest_syrk *InstancePtr, u32 Data);
u32 XTest_syrk_Get_v0(XTest_syrk *InstancePtr);
void XTest_syrk_Set_v1(XTest_syrk *InstancePtr, u32 Data);
u32 XTest_syrk_Get_v1(XTest_syrk *InstancePtr);

void XTest_syrk_InterruptGlobalEnable(XTest_syrk *InstancePtr);
void XTest_syrk_InterruptGlobalDisable(XTest_syrk *InstancePtr);
void XTest_syrk_InterruptEnable(XTest_syrk *InstancePtr, u32 Mask);
void XTest_syrk_InterruptDisable(XTest_syrk *InstancePtr, u32 Mask);
void XTest_syrk_InterruptClear(XTest_syrk *InstancePtr, u32 Mask);
u32 XTest_syrk_InterruptGetEnabled(XTest_syrk *InstancePtr);
u32 XTest_syrk_InterruptGetStatus(XTest_syrk *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
