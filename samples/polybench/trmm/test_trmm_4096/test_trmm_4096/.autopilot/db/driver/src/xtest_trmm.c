// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
/***************************** Include Files *********************************/
#include "xtest_trmm.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XTest_trmm_CfgInitialize(XTest_trmm *InstancePtr, XTest_trmm_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XTest_trmm_Start(XTest_trmm *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL) & 0x80;
    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XTest_trmm_IsDone(XTest_trmm *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XTest_trmm_IsIdle(XTest_trmm *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XTest_trmm_IsReady(XTest_trmm *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XTest_trmm_EnableAutoRestart(XTest_trmm *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL, 0x80);
}

void XTest_trmm_DisableAutoRestart(XTest_trmm *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_AP_CTRL, 0);
}

void XTest_trmm_Set_v0(XTest_trmm *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_V0_DATA, Data);
}

u32 XTest_trmm_Get_v0(XTest_trmm *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_V0_DATA);
    return Data;
}

void XTest_trmm_InterruptGlobalEnable(XTest_trmm *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_GIE, 1);
}

void XTest_trmm_InterruptGlobalDisable(XTest_trmm *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_GIE, 0);
}

void XTest_trmm_InterruptEnable(XTest_trmm *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_IER);
    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_IER, Register | Mask);
}

void XTest_trmm_InterruptDisable(XTest_trmm *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_IER);
    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_IER, Register & (~Mask));
}

void XTest_trmm_InterruptClear(XTest_trmm *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_trmm_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_ISR, Mask);
}

u32 XTest_trmm_InterruptGetEnabled(XTest_trmm *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_IER);
}

u32 XTest_trmm_InterruptGetStatus(XTest_trmm *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_trmm_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_TRMM_CTRL_ADDR_ISR);
}

