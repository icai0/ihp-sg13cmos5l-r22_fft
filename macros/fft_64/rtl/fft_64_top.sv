// SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
// Description: This file implements the top-level wrapper module
// of the fft_64 macro in SystemVerilog.

`default_nettype none
`ifndef __FFT_64_TOP__
`define __FFT_64_TOP__

module fft_64_top #(
  parameter  int unsigned CTR_MAX = `FFT_64_MAX_DEFAULT,
  localparam int unsigned CTR_BW  = $clog2(CTR_MAX + 1)
)(
  input logic               clock_i,
  input logic               reset_n_i,
  input logic               enable_i,

  output logic [CTR_BW-1:0] fft_64_value_o
);

  // Internal active-high reset (wrapper handles polarity conversion)
  logic reset;
  assign reset = ~reset_n_i;

  // Embed Fft_64
  fft_64 #(
    .CTR_BW(CTR_BW),
    .CTR_MAX(CTR_MAX)
  ) fft_64_0 (
    .clock_i(clock_i),
    .reset_i(reset),
    .enable_i(enable_i),
    .fft_64_value_o(fft_64_value_o)
  );
endmodule // fft_64_top

`endif
`default_nettype wire
