## What it is

This project is a first attempt at making an analog project, after a string of digital projects. Make it low frequency, low power, to get started (and as some hope, learn to actually use SPICE). And if possible, useful! A Power Manager is a good candidate, as all digital chips need a proper reset, UVLO, Vcore and Vio, plus some bells and whistles. Here the pass transistors are external to keep silicon surface and currents low.

It's also a good opportunity to collaborate with Basile and show him the wonders of Tiny Tapeout !

Due to Tiny Tapeout tiles limiting the analog pins to 0-3.3V, it is not possible to regulate a 3.3V supply (no margin, no drive becomes possible). So let's imagine a circuit with 2.5V for the IO (conveniently a 1:1 resistor divider). The ratio could be changed later at will for other projects.

## The pins

The project uses all 6 analog pins, though a real/full custom chip would need only 4 or even 3 since with TT, we can't mess with the power supply rails (already controlled offchip). So let's imagine this TT project somehow controls another custom chip made by IHP.

There are 3 groups of 2 pins (one in, one out) that provide excellent overall observability and controllability, and mirror the 3 main blocks :

* The source voltage is received by pin Vin, limited to +3.3V by the main analog MUX (which also introduces some resistance). A bandgap creates a stable 1.23V reference, output on pin NR for extra filtering and disabling (when this output is forced low/grounded).

* A first block regulates the Vcore=1.23V rail with an OpAmp, comparing the bandgap with the SENSE12 pin to drive the DRV12 pin.

* A second block regulates the 2.5V rail with anotber OpAmp, comparing the bandgap with the SENSE25 pin to drive the DRV25 pin.

(note that the system-provided rst_n and clk input signals are not used)

## Internals

* _"Some electroniqc logic"_ (a mix of analog comparators and digital gates) ensures that the 1.23V rail is fully active before the 2.5V rail gets enabled after some delay. It reads the external digital SLEEP and reset_in pins (as well as the "dropout" flags from both regulators) and creates the reset_out output signal for regular logic.

* Some temporisations ensure that the timings and levels are appropriate, based on the integrated LFO divided down to about 10Hz by a cascade of divide-by-two cells.

Enjoy this lousy, preliminary, already outdated sketch below:

![](IPM_general.1500.jpg)

### Block 1 : UVLO, Intenal Regulators and Reference

* A first circuit works as detector of Vin's level and UnderVoltage Lock Out : a sort of comparator with hysteresis. It asserts a first reset signal (VIN_OK) when Vin >= 2.8, and disables it at Vin <= 2.6.

* The UVLO's "ladder" of FET clamps generates rough reference voltages to control other internal power supplies. Approx. 1V/8µA is sent to the block 4 while approx 2V @ 60µA feeds the bangap reference + buffer.

* The bandgap's reference is buffered (AOP follower) then the output goes through a 1M resistor (1.2V / 1M = 1.2µA). This weaker signal goes to the NR (Noise Reduction pin) and the other blocks. The buffer also outputs a flag that indicates if the external cap is about 90% charged. In this case, the series resistor's value is decreased to 100K or less, providing better dynamic regulation. The delay to load the capacitor is used by the sequencer and is roughly RC. At about 1nF/ms, 100nF buy you about 100ms before the other circuits are enabled.


### Blocks 2 & 3 : External Regulators

The two regulator blocks are identical, except for the FB pin of the 2.5V regulator halved by a resistor divider to follow the 1.23V reference voltage.

An op-amp compares the bandgap's filtered voltage to the FB pin, and drives the output down to control the gate or base of a transistor (P-FET or PNP).

The "dropout" condition is detected when the sense pin is too low while the drive level is near the negative rail.


### Block 4 : LFO & FSM

...


## External hardware

DMMs, a low voltage PSU, some caps and a pair of low-threshold P-FET (like AO3401A or FDN342P) or BC557C.

## How to test

Follow the schematic ;-)

* connect the REF cap and the 2 transistors

* Bring Vin to at least 2.9V

* Observe NR then SENSE12 then SENSE25 reach their nominal levels

* Observe the frequencies on LFO_out and VLFO_out (digital pins)

* Draw more current from SENSE12 and/or SENSE25, see the effects of changing Vin on the voltages of DR12 and DR25, or the status flags reset_out
