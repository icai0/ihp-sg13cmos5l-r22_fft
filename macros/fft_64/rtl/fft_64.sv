`default_nettype none
`ifndef __FFT_64__
`define __FFT_64__

module fft_64 #(parameter WIDTH = 12)(
    input logic clk, rst,
    input logic signed [WIDTH-1:0] in_real, in_im,
    output logic signed [WIDTH-1:0] out_real, out_im
);
    logic signed [WIDTH-1:0] u1_out_real, u1_out_im, u2_out_real, u2_out_im;
    sdf_unit #(64, WIDTH) u1(clk, rst, in_real, in_im, u1_out_real, u1_out_im);
    sdf_unit #(16, WIDTH) u2(clk, rst, u1_out_real, u1_out_im, u2_out_real, u2_out_im);
    sdf_unit #(4, WIDTH) u3(clk, rst, u2_out_real, u2_out_im, out_real, out_im);
endmodule

`endif
`default_nettype wire
