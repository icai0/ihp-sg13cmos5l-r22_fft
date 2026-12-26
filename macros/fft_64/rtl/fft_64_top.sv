`default_nettype none
`ifndef __FFT_64_TOP__
`define __FFT_64_TOP__

module fft_64_top (
  input  logic clock_i,
  input  logic reset_n_i,

  input  logic signed [`FFT_64_WIDTH-1:0] in_real,
  input  logic signed [`FFT_64_WIDTH-1:0] in_im,

  output logic signed [`FFT_64_WIDTH-1:0] out_real,
  output logic signed [`FFT_64_WIDTH-1:0] out_im
);

  logic reset;
  assign reset = ~reset_n_i;

  fft_64 #(`FFT_64_WIDTH) i_fft_64 (clock_i, reset, in_real, in_im, out_real, out_im);

endmodule // fft_64_top

`endif
`default_nettype wire