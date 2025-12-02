// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
/***************************** Include Files *********************************/
#include "xtest_gesummv.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XTest_gesummv_CfgInitialize(XTest_gesummv *InstancePtr, XTest_gesummv_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XTest_gesummv_Start(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL) & 0x80;
    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XTest_gesummv_IsDone(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XTest_gesummv_IsIdle(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XTest_gesummv_IsReady(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XTest_gesummv_EnableAutoRestart(XTest_gesummv *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL, 0x80);
}

void XTest_gesummv_DisableAutoRestart(XTest_gesummv *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_AP_CTRL, 0);
}

void XTest_gesummv_Set_v0(XTest_gesummv *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_V0_DATA, Data);
}

u32 XTest_gesummv_Get_v0(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_V0_DATA);
    return Data;
}

void XTest_gesummv_Set_v1(XTest_gesummv *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_V1_DATA, Data);
}

u32 XTest_gesummv_Get_v1(XTest_gesummv *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_V1_DATA);
    return Data;
}

void XTest_gesummv_InterruptGlobalEnable(XTest_gesummv *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_GIE, 1);
}

void XTest_gesummv_InterruptGlobalDisable(XTest_gesummv *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_GIE, 0);
}

void XTest_gesummv_InterruptEnable(XTest_gesummv *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_IER);
    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_IER, Register | Mask);
}

void XTest_gesummv_InterruptDisable(XTest_gesummv *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_IER);
    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_IER, Register & (~Mask));
}

void XTest_gesummv_InterruptClear(XTest_gesummv *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XTest_gesummv_WriteReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_ISR, Mask);
}

u32 XTest_gesummv_InterruptGetEnabled(XTest_gesummv *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_IER);
}

u32 XTest_gesummv_InterruptGetStatus(XTest_gesummv *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XTest_gesummv_ReadReg(InstancePtr->Ctrl_BaseAddress, XTEST_GESUMMV_CTRL_ADDR_ISR);
}

