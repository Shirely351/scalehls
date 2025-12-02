// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
/***************************** Include Files *********************************/
#include "xtest_syr2k.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XTest_syr2k_CfgInitialize(XTest_syr2k *InstancePtr, XTest_syr2k_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XTest_syr2k_Start(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL) & 0x80;
    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XTest_syr2k_IsDone(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XTest_syr2k_IsIdle(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XTest_syr2k_IsReady(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XTest_syr2k_EnableAutoRestart(XTest_syr2k *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL, 0x80);
}

void XTest_syr2k_DisableAutoRestart(XTest_syr2k *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_AP_CTRL, 0);
}

void XTest_syr2k_Set_v0(XTest_syr2k *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_V0_DATA, Data);
}

u32 XTest_syr2k_Get_v0(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_V0_DATA);
    return Data;
}

void XTest_syr2k_Set_v1(XTest_syr2k *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_V1_DATA, Data);
}

u32 XTest_syr2k_Get_v1(XTest_syr2k *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_V1_DATA);
    return Data;
}

void XTest_syr2k_InterruptGlobalEnable(XTest_syr2k *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_GIE, 1);
}

void XTest_syr2k_InterruptGlobalDisable(XTest_syr2k *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_GIE, 0);
}

void XTest_syr2k_InterruptEnable(XTest_syr2k *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_IER);
    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_IER, Register | Mask);
}

void XTest_syr2k_InterruptDisable(XTest_syr2k *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_IER);
    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_IER, Register & (~Mask));
}

void XTest_syr2k_InterruptClear(XTest_syr2k *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_syr2k_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_ISR, Mask);
}

u32 XTest_syr2k_InterruptGetEnabled(XTest_syr2k *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_IER);
}

u32 XTest_syr2k_InterruptGetStatus(XTest_syr2k *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_syr2k_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_SYR2K_CTRL_ADDR_ISR);
}

