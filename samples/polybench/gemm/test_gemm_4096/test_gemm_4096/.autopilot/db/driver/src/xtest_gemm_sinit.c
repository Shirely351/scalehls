// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xtest_gemm.h"

extern XTest_gemm_Config XTest_gemm_ConfigTable[];

XTest_gemm_Config *XTest_gemm_LookupConfig(u16 DeviceId) {
	XTest_gemm_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XTEST_GEMM_NUM_INSTANCES; Index++) {
		if (XTest_gemm_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XTest_gemm_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XTest_gemm_Initialize(XTest_gemm *InstancePtr, u16 DeviceId) {
	XTest_gemm_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XTest_gemm_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XTest_gemm_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

