// SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
// Description: This file implements an N-bit up fft_64 with
// synchronous reset & enable in SystemVerilog.

`default_nettype none
`ifndef __FFT_64__
`define __FFT_64__

module fft_64 #(
  parameter int unsigned       CTR_BW  = 8,
  parameter logic [CTR_BW-1:0] CTR_MAX = 2**CTR_BW - 1
)(
  input logic               clock_i,
  input logic               reset_i,
  input logic               enable_i,

  output logic [CTR_BW-1:0] fft_64_value_o
);

  // Fft_64 implementation
  always_ff @(posedge clock_i) begin
    if (reset_i) begin
      // Synchronous reset clears the fft_64 value
      fft_64_value_o <= '0;
    end else if (enable_i) begin
      // Increment the fft_64 value by 1, wrap around at CTR_MAX
      if (fft_64_value_o == CTR_MAX) begin
        fft_64_value_o <= '0;
      end else begin
        fft_64_value_o <= fft_64_value_o + 1;
      end
    end
  end

endmodule // fft_64

`endif
`default_nettype wire
