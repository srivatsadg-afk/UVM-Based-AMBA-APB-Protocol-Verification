# APB UVM Verification Test Plan

## 1. Objective
Verify the functionality and protocol compliance of the AMBA APB slave using UVM.

## 2. Test Scenarios

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| APB_TC_01 | Reset operation | DUT enters idle state |
| APB_TC_02 | Single write transfer | Data is written correctly |
| APB_TC_03 | Single read transfer | Correct data is read |
| APB_TC_04 | Multiple write transfers | All writes complete correctly |
| APB_TC_05 | Byte strobe operation | Selected bytes are updated |
| APB_TC_06 | Invalid address access | PSLVERR is asserted |
| APB_TC_07 | Wait state handling | Transfer completes when PREADY is asserted |
| APB_TC_08 | Back-to-back transfers | Transfers complete correctly |

## 3. Verification Components
- UVM Driver
- UVM Monitor
- UVM Sequencer
- UVM Agent
- UVM Scoreboard
- SystemVerilog Assertions

## 4. Expected Outcome
The verification environment should detect protocol violations and incorrect data transfers.
