# APB Functional Coverage Plan

## 1. Objective
Measure how effectively the APB verification environment exercises the protocol features.

## 2. Coverage Items

| Coverage Item | Description |
|---|---|
| Read transfer | APB read operation |
| Write transfer | APB write operation |
| Address | Valid and invalid addresses |
| Byte strobe | Different PSTRB combinations |
| Wait states | Transfers with wait cycles |
| Error response | PSLVERR assertion |
| Reset | Reset behavior |

## 3. Coverage Goals
- Exercise both read and write transfers.
- Cover all valid register addresses.
- Exercise byte strobe combinations.
- Exercise wait-state behavior.
- Check error responses for invalid addresses.

## 4. Coverage Status
Coverage results will be added after simulation and analysis.

## 5. Note
This document describes the planned coverage. Actual coverage percentages must be obtained from simulation.
