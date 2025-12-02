// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.2 (64-bit)
// Tool Version Limit: 2019.12
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xtest_gesummv.h"

extern XTest_gesummv_Config XTest_gesummv_ConfigTable[];

XTest_gesummv_Config *XTest_gesummv_LookupConfig(u16 DeviceId) {
	XTest_gesummv_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XTEST_GESUMMV_NUM_INSTANCES; Index++) {
		if (XTest_gesummv_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XTest_gesummv_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XTest_gesummv_Initialize(XTest_gesummv *InstancePtr, u16 DeviceId) {
	XTest_gesummv_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XTest_gesummv_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XTest_gesummv_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

