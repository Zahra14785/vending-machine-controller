# 🥤 Vending Machine Controller — Verilog FSM

A **Finite State Machine (FSM)-based vending machine controller** implemented in Verilog.

The system models the operation of a vending machine by handling product selection, coin insertion, balance tracking, product dispensing, and change return. The design includes a simulation testbench and FPGA constraint file for hardware implementation.

---

## 🚀 Features

- **Finite State Machine Design**
  - Five operational states:
    - IDLE
    - SELECT
    - COLLECT
    - DISPENSE
    - CHANGE

- **Coin Handling**
  - Accepts coins of 5, 10, and 20 units
  - Accumulates the inserted amount as the current balance

- **Multiple Product Selection**
  - Supports 5 products
  - Each product has a different price

- **Automatic Dispensing**
  - Compares the current balance with the selected product price
  - Dispenses the product when sufficient balance has been inserted

- **Change Handling**
  - Detects overpayment
  - Transitions to the CHANGE state when change must be returned

- **Configurable Dispense Timing**
  - Uses a configurable `DISPENSE_TIME` parameter

- **FPGA Output Indicators**
  - Balance LED output
  - Dispense indicator
  - Change indicator

- **Simulation Testbench**
  - Verifies product selection, coin insertion, balance handling, dispensing, and change behavior

---

## 🧠 FSM Overview

The controller is implemented using five states:

| State | Description |
|---|---|
| `IDLE` | Waits for the vending operation to begin |
| `SELECT` | Handles product selection |
| `COLLECT` | Accepts coins and tracks the current balance |
| `DISPENSE` | Activates the product dispensing operation |
| `CHANGE` | Handles change after overpayment |

### Basic State Flow

```text
        ┌─────────┐
        │  IDLE   │
        └────┬────┘
             ↓
        ┌─────────┐
        │ SELECT  │
        └────┬────┘
             ↓
        ┌─────────┐
        │ COLLECT │
        └────┬────┘
             ↓
        ┌──────────┐
        │ DISPENSE │
        └────┬─────┘
             ↓
        ┌─────────┐
        │ CHANGE  │
        └────┬────┘
             │
             └────────→ IDLE
```

Depending on the inserted amount, the controller can return to `IDLE` without requiring change.

---

## 🪙 Coin Handling

The vending machine accepts three coin values:

| Coin | Value |
|---|---:|
| Coin 1 | 5 units |
| Coin 2 | 10 units |
| Coin 3 | 20 units |

Inserted coins are accumulated until the balance is sufficient to purchase the selected product.

---

## 🧾 Product Pricing

The controller supports five product selections:

| Product ID | Price |
|---:|---:|
| 0 | 5 units |
| 1 | 10 units |
| 2 | 15 units |
| 3 | 20 units |
| 4 | 25 units |

---

## ⚙️ How It Works

1. The controller begins in the `IDLE` state.
2. A product is selected.
3. The corresponding product price is determined.
4. Coins are inserted into the machine.
5. The controller updates the current balance.
6. The balance is compared with the selected product price.
7. When sufficient balance is available, the machine enters the `DISPENSE` state.
8. If the user has overpaid, the controller handles the remaining amount through the `CHANGE` state.
9. The controller returns to its initial state for the next transaction.

---

## 📊 Main Signals

| Signal | Type | Description |
|---|---|---|
| `clk` | Input | System clock |
| `reset` | Input | Resets the vending machine controller |
| `insert` | Input | Indicates coin insertion |
| `product` | Input | Selects a product |
| `coin` | Input | Represents the inserted coin |
| `balance_led` | Output | Displays the current balance |
| `dispense_led` | Output | Indicates product dispensing |
| `change_led` | Output | Indicates change handling |

---

## 🧪 Testbench

The included Verilog testbench is used to verify the controller's behavior under different transaction scenarios.

Testing includes:

- Product selection
- Multiple coin insertions
- Different coin combinations
- Insufficient balance
- Sufficient balance
- Overpayment
- Product dispensing
- Change handling
- Reset behavior

The testbench allows the FSM transitions and output signals to be observed during simulation.

---

## 🛠️ Tools & Technologies

- **Verilog HDL**
- **Finite State Machines (FSM)**
- **Xilinx Vivado**
- **Vivado Simulator / ModelSim**
- **FPGA Constraint File (XDC)**

---

## 📁 Project Structure

```text
📦 vending-machine-controller
│
├── src/
│   └── vmc.v
│
├── testbench/
│   └── vmc_tb.v
│
├── constraints/
│   └── vmc.xdc
│
├── README.md
└── .gitignore
```

### File Description

| File | Purpose |
|---|---|
| `vmc.v` | Main Verilog implementation of the vending machine FSM |
| `vmc_tb.v` | Simulation testbench |
| `vmc.xdc` | FPGA pin and hardware constraints |
| `README.md` | Project documentation |
| `.gitignore` | Excludes unnecessary generated files from Git |

---

## ▶️ Simulation

To simulate the project in Vivado:

1. Create or open a Vivado project.
2. Add `src/vmc.v` as a design source.
3. Add `testbench/vmc_tb.v` as a simulation source.
4. Add `constraints/vmc.xdc` as a constraints file when targeting the FPGA.
5. Set the appropriate module as the simulation top.
6. Run behavioral simulation.
7. Observe the FSM behavior and output signals in the waveform viewer.

---

## 💡 What I Learned

This project provided hands-on experience with:

- Designing sequential digital systems using Verilog
- Implementing Finite State Machines
- Separating controller behavior into operational states
- Designing coin and balance handling logic
- Implementing product selection and dispensing logic
- Writing Verilog testbenches
- Simulating digital designs
- Working with FPGA constraints and hardware-oriented design

---

## 👤 Author

**Zahra Aliabbas**
