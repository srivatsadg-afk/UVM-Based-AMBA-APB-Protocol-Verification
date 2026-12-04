# UVM Testbench Architecture

## 1. Overview
The testbench uses UVM components to generate, drive, monitor and check APB transactions.

## 2. Architecture Components

### Sequence
Generates randomized APB transactions.

### Sequencer
Provides transactions to the driver.

### Driver
Converts transactions into APB signal activity.

### Monitor
Observes APB transfers and publishes completed transactions.

### Agent
Contains the driver, sequencer and monitor.

### Scoreboard
Checks the received data against expected results.

### Environment
Connects the agent and scoreboard.

### Test
Creates the environment and starts the sequence.

## 3. Transaction Flow

Sequence -> Sequencer -> Driver -> APB Interface -> DUT

APB Interface -> Monitor -> Scoreboard

## 4. Main Objective
Create a reusable UVM testbench to verify APB read and write operations, data integrity and protocol behavior.
