# DSP Multiply-Accumulate (MAC) Accelerator

A hardware Multiply-Accumulate (MAC) accelerator designed in Verilog RTL and verified using a class-based SystemVerilog verification environment with functional coverage in Xilinx Vivado 2021.1.

## Architecture & RTL Modules
* **Operation:** Performs `Accumulator = Accumulator + (Operand_A × Operand_B)`
* **Data Width:** `[e.g., 8-bit / 16-bit inputs, 32-bit accumulator]`
* **Control Signals:** `RESET`, `CLEAR`, `ENABLE`, and `OVERFLOW` detection
* **RTL Files:**
  * `mac_top.v` — Top-level MAC integration module
  * `mac_multiplier.v` — Multiplier datapath block
  * `mac_accumulator.v` — Accumulator and overflow logic

## SystemVerilog Verification Environment
Verified using a modular, class-based testbench (`mac_functional_tb.sv`):
* `mac_pkg.sv` — Verification package combining all testbench classes
* `mac_interface.sv` — Virtual interface connecting DUT and testbench
* `mac_transaction.sv` — Transaction class with randomized stimulus fields
* `mac_generator.sv` — Generates constrained-random and directed transactions
* `mac_driver.sv` — Drives transactions onto the DUT interface
* `mac_monitor.sv` — Samples DUT inputs and outputs
* `mac_refrence_model.sv` — Golden reference model for expected output calculation
* `mac_scoreboard.sv` — Compares DUT outputs against the reference model
* `mac_coverage.sv` — Functional coverage model tracking coverpoints
* `mac_environment.sv` & `mac_test.sv` — Top-level verification environment and test execution

## Verification & Coverage Results
* **Total Transactions:** 535 Passed | 0 Failed
* **Simulation Time:** 5387 ns
* **Overall Functional Coverage:** **86.31%**

| Coverpoint | Coverage |
| :--- | :---: |
| RESET | 100.00% |
| CLEAR | 100.00% |
| ENABLE | 100.00% |
| OPERAND A | 100.00% |
| OPERAND B | 100.00% |
| ACTION | 100.00% |
| PRODUCT | 100.00% |
| ACCUMULATOR | 80.00% |
| OVERFLOW | 100.00% |

### Simulation & Coverage Report
![Functional Coverage Report](Screenshot%20(791).png)

