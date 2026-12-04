# APB UVM Verification Methodology

## 1. Overview
This project uses the Universal Verification Methodology (UVM) to verify an AMBA APB slave.

## 2. Verification Architecture

The testbench consists of:

- Sequence: Generates APB transactions.
- Sequencer: Sends transactions to the driver.
- Driver: Drives APB signals.
- Monitor: Observes APB transfers.
- Agent: Groups driver, sequencer and monitor.
- Scoreboard: Checks expected and actual data.
- Environment: Connects verification components.
- Test: Starts the verification sequence.

## 3. Verification Flow

1. Reset the DUT.
2. Generate APB transactions.
3. Drive transactions through the APB interface.
4. Monitor completed transfers.
5. Compare read data using the scoreboard.
6. Check protocol behavior using assertions.

## 4. Verification Goals

- Verify read and write operations.
- Verify byte strobe functionality.
- Verify wait-state handling.
- Verify invalid address responses.
- Detect APB protocol violations.

## 5. Tools

- SystemVerilog
- UVM
- Synopsys VCS
- GitHub
