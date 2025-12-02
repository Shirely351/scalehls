// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xtest_trmm.h"

extern XTest_trmm_Config XTest_trmm_ConfigTable[];

XTest_trmm_Config *XTest_trmm_LookupConfig(u16 DeviceId) {
	XTest_trmm_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XTEST_TRMM_NUM_INSTANCES; Index++) {
		if (XTest_trmm_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XTest_trmm_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XTest_trmm_Initialize(XTest_trmm *InstancePtr, u16 DeviceId) {
	XTest_trmm_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XTest_trmm_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XTest_trmm_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

