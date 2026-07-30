# TangNano20kDesigns

A collection of Verilog/SystemVerilog designs I made using the [Sipeed Tang Nano 20K](https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-20K/Nano-20K.html) FPGA board. In this repo you can find designs for the TangNano20k specifically but also standalone RTL designs with testbenches.

## Toolchain

For the designs I use the [Gowin FPGA IDE](https://wiki.sipeed.com/hardware/en/tang/common-doc/install-the-ide.html), as adviced by the official sipeed wiki. Gowin's IDE handles synthesis, place-and-route, and bitstream generation (essentially all EDA) for the TangNano20k.

## Getting Started

If you would like to try the designs I have made for yourself feel free to grab a TangNano20k and follow along:

1. Install the Gowin IDE per [Sipeed's setup guide](https://wiki.sipeed.com/hardware/en/tang/common-doc/install-the-ide.html).
2. Open a `.gprj` project (e.g. `Blink_ledA/Blink_ledA.gprj`) directly in the IDE to synthesize and program the board.
3. For standalone modules in `ModuleDesigns/`, simulate with your preferred simulator using the provided `.f` file lists and testbenches.
