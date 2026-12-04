# Mutation-Based Verification Plan

## 1. Objective
Evaluate the quality of the APB UVM verification environment by introducing controlled design faults (mutations) and checking whether the testbench detects them.

## 2. Planned Mutations

| Mutation ID | Injected Fault | Expected Detection |
|---|---|---|
| MUT_01 | Incorrect read data | Scoreboard |
| MUT_02 | Incorrect write data | Scoreboard |
| MUT_03 | Incorrect PREADY behavior | Assertion |
| MUT_04 | Incorrect PSLVERR response | Scoreboard |
| MUT_05 | Incorrect byte strobe handling | Scoreboard |

## 3. Mutation Testing Process
1. Run the baseline design.
2. Introduce one mutation at a time.
3. Run the UVM testbench.
4. Observe whether the mutation is detected.
5. Record the result.

## 4. Mutation Status

Actual mutation results will be recorded after simulation.

## 5. Objective of Assessment
Identify weaknesses in the verification environment and improve test quality.
