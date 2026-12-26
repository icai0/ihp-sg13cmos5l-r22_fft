`default_nettype none
`ifndef __SDF_UNIT__
`define __SDF_UNIT__

module sdf_unit #(parameter LENGTH = 64, WIDTH = 12)(
    input logic clk, rst,
    input logic signed [WIDTH-1:0] in_real, in_im,
    output logic signed [WIDTH-1:0] out_real, out_im
);
    logic signed [WIDTH-1:0] s1_out_real, s1_out_im;
    butterfly_unit_s1 #(LENGTH, WIDTH) s1(clk, rst, in_real, in_im, s1_out_real, s1_out_im);
    butterfly_unit_s2 #(LENGTH / 2, WIDTH) s2(clk, rst, s1_out_real, s1_out_im, out_real, out_im);
endmodule

`endif
`default_nettype wire