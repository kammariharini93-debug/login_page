
## Description

This project implements a simple digital login system using Verilog HDL.

The system compares an entered 4-digit password with a predefined stored password.

## Features

* Password verification
* Login success indication
* Login failure indication
* Synchronous login checking
* Reset functionality
* Verilog testbench for simulation

## Stored Password

```text
1234
```

## Inputs

| Input              | Description              |
| ------------------ | ------------------------ |
| `clk`              | Clock signal             |
| `reset`            | Reset signal             |
| `login`            | Login request            |
| `entered_password` | 4-digit entered password |

## Outputs

| Output          | Description                     |
| --------------- | ------------------------------- |
| `login_success` | HIGH when password is correct   |
| `login_failed`  | HIGH when password is incorrect |


