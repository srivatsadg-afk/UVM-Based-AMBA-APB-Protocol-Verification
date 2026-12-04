# UVM-Based Verification of AMBA APB Protocol

A SystemVerilog and UVM-based verification environment for validating the AMBA Advanced Peripheral Bus (APB) protocol, with assertion-guided checking, functional coverage, and mutation-based verification.

<p align="center">
  <img src="https://img.shields.io/badge/Language-SystemVerilog-blue" />
  <img src="https://img.shields.io/badge/Methodology-UVM-orange" />
  <img src="https://img.shields.io/badge/Protocol-AMBA%20APB-green" />
  <img src="https://img.shields.io/badge/Status-In%20Development-yellow" />
</p>

1. Project Overview

The AMBA APB protocol is widely used for communication between low-bandwidth peripherals and system components in System-on-Chip (SoC) designs.

This project develops a reusable UVM-based verification environment for an APB slave design. It aims to verify protocol behavior, transaction correctness, error handling, and response timing.

The project also explores assertion-guided coverage closure and mutation-based quality assessment to evaluate how effectively the verification environment detects design faults.

2. Project Objectives

- Develop a reusable UVM verification environment.
- Verify APB read and write transactions.
- Validate setup and access phase behavior.
- Check wait-state handling and transfer completion.
- Verify invalid-address and error-response behavior.
- Implement SystemVerilog Assertions (SVA).
- Develop functional coverage models.
- Evaluate verification effectiveness through mutation testing.

3. Key Features

| Feature | Description |
|---|---|
| UVM Testbench | Reusable agent-based verification architecture |
| APB Transactions | Read and write transaction generation |
| Driver and Monitor | Transaction driving and protocol monitoring |
| Scoreboard | Expected-versus-actual response checking |
| Assertions | Protocol rule checking using SVA |
| Functional Coverage | Measurement of exercised scenarios |
| Mutation Testing | Assessment of fault-detection effectiveness |

4. Verification Architecture

The testbench follows a modular UVM architecture.

**Main components:**

- **Sequence:** Generates APB transactions.
- **Sequencer:** Controls transaction flow.
- **Driver:** Converts transactions into APB signal activity.
- **Monitor:** Observes completed APB transfers.
- **Scoreboard:** Checks DUT responses against expected behavior.
- **Agent:** Groups the driver, sequencer, and monitor.
- **Environment:** Integrates the agent and scoreboard.
- **Test:** Configures and executes the verification scenario.
- **Assertions:** Independently check selected APB protocol properties.

5. APB Protocol Overview

The APB protocol uses two primary transfer phases:

**Setup Phase**
- PSEL is asserted.
- PENABLE is low.
- Address and control signals are presented.

**Access Phase**
- PSEL remains asserted.
- PENABLE is asserted.
- The transfer completes when PREADY is high.

The verification environment checks the behavior of these phases and the corresponding slave responses.

6. Repository Structure

```text
UVM-Based-AMBA-APB-Protocol-Verification/
│
├── assertions/
│   └── apb_assertions.sv
│
├── docs/
│   ├── apb_protocol_signals.md
│   ├── functional_coverage.md
│   ├── mutation_testing_plan.md
│   ├── uvm_testbench_architecture.md
│   └── verification_methodology.md
│
├── results/
│   └── simulation_results.md
│
├── rtl/
│   └── apb_slave.sv
│
├── scripts/
│   ├── clean.sh
│   ├── coverage.sh
│   ├── filelist.f
│   ├── regression.sh
│   └── run_sim.sh
│
├── tb/
│   ├── apb_if.sv
│   ├── apb_agent.sv
│   ├── apb_driver.sv
│   ├── apb_env.sv
│   ├── apb_monitor.sv
│   ├── apb_scoreboard.sv
│   ├── apb_seq_item.sv
│   ├── apb_sequence.sv
│   ├── apb_test.sv
│   └── tb_top.sv
│
├── tests/
│   └── test_plan.md
│
└── README.md
```

7. Tools and Technologies

- SystemVerilog
- Universal Verification Methodology (UVM)
- SystemVerilog Assertions (SVA)
- Synopsys VCS (planned simulation environment)
- Git and GitHub

8. Simulation and Execution

The simulation scripts are prepared for a Synopsys VCS environment with UVM support.

From the project root:

```bash
chmod +x scripts/run_sim.sh
./scripts/run_sim.sh
```

**Note:** Compilation and simulation are not yet validated. A compatible simulator with UVM and assertion support is required.

9. Verification Plan

The planned verification scenarios include:

- APB write transactions.
- APB read transactions.
- Back-to-back transfers.
- Wait-state handling.
- Byte-strobe behavior.
- Invalid-address accesses.
- Error-response checking.
- Reset behavior.
- Assertion checking.

10. Coverage and Mutation-Based Assessment

The project aims to use functional coverage to measure verification scenario completeness.

Mutation-based assessment will introduce controlled design faults and evaluate whether the verification environment detects them.

Planned measurements include:

- Functional coverage.
- Assertion pass/fail results.
- Mutations detected.
- Mutations not detected.
- Mutation detection effectiveness.

**Results:** Pending simulator execution and mutation experiments.

11. Project Status

- [x] APB slave RTL structure
- [x] UVM testbench component structure
- [x] APB assertion module and top-level instantiation
- [x] Simulation file list
- [x] Simulation script preparation
- [ ] First successful compilation
- [ ] UVM simulation execution
- [ ] Functional coverage analysis
- [ ] Mutation testing
- [ ] Final verification results

12. Future Enhancements

- Extend APB protocol scenario coverage.
- Add more assertion properties.
- Improve constrained-random stimulus generation.
- Expand mutation operators.
- Analyze coverage closure and fault-detection effectiveness.

13. Author

**Project:** UVM-Based Verification of AMBA APB Protocol

**Focus Areas:** VLSI Design, SystemVerilog, UVM, Functional Verification, Assertion-Based Verification.

---

*This project is being developed as an academic and technical exploration of reusable UVM-based verification and verification-quality assessment.*
