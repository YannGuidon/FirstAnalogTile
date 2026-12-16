## What it is

This project is a first attempt at making an analog project. Make it low frequency, low power, to get started. A Power Manager is a good candidate, as chips need a proper reset, Vcore and Vio. But the pass transistors are external to keep surface and currents low.


## How it works

* The source voltage is received by Vin, limited to +3.3V by the analog MUX.

* A bandgap creates a stable 1.25V reference, with pin NR for extra filtering and disabling.

* A first block regulates the 1.25V rail with an OpAmp, comparing the bandgap with the SENSE12 pin to drive the DRV12 pin.

* A second block regulates the 2.5V rail with anotber OpAmp, comparing the bandgap with the SENSE25 pin to drive the DRV25 pin.

* some analog logic ensures that 1.2V is active before 2.5V gets enabled, reading the digital SHUTDOWN pin and creating the RST_N signal for regular logic.

* Some temporisations ensure that the timings and levels are appropriate

## How to test

Follow the schematic ;-)

## External hardware

DMMs, a low voltage PSU, some caps and a pair of low-threshold P-FET
