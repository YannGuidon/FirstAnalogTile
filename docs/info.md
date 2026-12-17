## What it is

This project is a first attempt at making an analog project. Make it low frequency, low power, to get started. And if possible, useful! A Power Manager is a good candidate, as all digital chips need a proper reset, UVLO, Vcore and Vio. Here the pass transistors are external to keep surface and currents low.

Due to Tiny Tapeout limiting the analog pins to 0-3.3V, it is not possible to regulate a 3.3V supply (no margin, no drive becomes possible). So let's imagine a circuit with 2.5V for the IO (conveniently a 1:1 resistor divider). The ratio could be changed at will for other projects.

## How it works

* The source voltage is received by pin Vin, limited to +3.3V by the analog MUX.

* A bandgap creates a stable 1.23V reference, with pin NR for extra filtering and disabling (when output is grounded)

* A first block regulates the 1.23V rail with an OpAmp, comparing the bandgap with the SENSE12 pin to drive the DRV12 pin.

* A second block regulates the 2.5V rail with anotber OpAmp, comparing the bandgap with the SENSE25 pin to drive the DRV25 pin.

* _"Some analog logic"_ ensures that 1.23V is active before 2.5V gets enabled after some delay, reading the external digital SHUTDOWN pin (as well as the "dropout" flags from both regulators) and creating the RST_N signal for regular logic.

* Some temporisations ensure that the timings and levels are appropriate

## How to test

Follow the schematic ;-)

The schematic : to be done.

## External hardware

DMMs, a low voltage PSU, some caps and a pair of low-threshold P-FET (like AO3401A or FDN342P)
