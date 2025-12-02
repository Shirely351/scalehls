// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xtest_syrk.h"

extern XTest_syrk_Config XTest_syrk_ConfigTable[];

XTest_syrk_Config *XTest_syrk_LookupConfig(u16 DeviceId) {
	XTest_syrk_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XTEST_SYRK_NUM_INSTANCES; Index++) {
		if (XTest_syrk_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XTest_syrk_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XTest_syrk_Initialize(XTest_syrk *InstancePtr, u16 DeviceId) {
	XTest_syrk_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XTest_syrk_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XTest_syrk_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

