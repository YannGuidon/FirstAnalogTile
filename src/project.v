/*
 * Copyright (c) 2026 Yann Guidon
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_yg_AnalogTile (
`ifdef USE_POWER_PINS
    input  wire       VGND,
    input  wire       VDPWR,    // 1.2v power supply
    input  wire       VAPWR,    // 3.3v power supply
`endif
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    inout  wire [7:0] ua,       // Analog pins, only ua[5:0] can be used (requires analog_pins > 0 in info.yaml)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

 /*
 Input pins :
   sleep : keep the 1.2V rail active but cuts down power from the other regulator, the LFO, ...
   reset_in : flush and/or restart the whole PM FSM
   Vio_boost : warn the regulation loop of increasing Vio current draw (TBD)

 Output pins :
   reset_out     : goes to 1 when the power-up sequence is complete and all rails are OK
   VIN_OK        : UVLO flag : Vin >= 2.8V
   LFO_out       : low frequency oscillator
   VLFO_out      : LFO divided down to about 10Hz (doubles as watchdog signal ?)
   Vcore_dropout : can't regulate Vore due to low Vin
   Vcore_under   : Vcore below about 90% of 1.2V
   Vio_dropout   : not enoug Vin to provide enough current on Vio
   Vio_under     : Vio below 90% of target voltage (2.5-0.25 = 2.25V)

 Analog pins :
   ua[0]: "VIN"      : supply, 2.6-3.3V
   ua[1]: "NR"       : bandgap's buffered output, capacitor for filtering & delay
   ua[2]: "DR12"     : low-going drive pin for external transistor to supply 1.2V
   ua[3]: "SENSE12"  : feedback pin, to be regulated at 1.2V
   ua[4]: "DR25"     : low-going drive pin for external transistor to supply 2.5V
   ua[5]: "SENSE25"  : feedback pin, to be regulated at 2.5V
 */

endmodule
