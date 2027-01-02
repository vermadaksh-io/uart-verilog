# uart-verilog

A UART transmitter and receiver that sends 8-bit data over one wire.

## How it works

```mermaid
flowchart LR
  B[Baud generator] -->|tick| T[Transmitter]
  T -->|serial line| R[Receiver]
  R --> D[8-bit data + valid]
```

- **Format:** 1 start bit, 8 data bits, 1 stop bit
- **Default speed:** 9600 baud with a 50 MHz clock
- **Receiver:** two flip-flop synchronizer, samples near the middle of each bit

## Result

The loopback test sends "GAURAV" and checks every letter.

![Waveform](docs/uart_rx_wave.png)

## Run it

```
mkdir results
iverilog -y rtl -o results/rx tb/uart_rx_tb.v
vvp results/rx
```

## Tools

Verilog, Icarus Verilog, GTKWave