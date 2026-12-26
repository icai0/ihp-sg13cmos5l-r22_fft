`default_nettype none
`ifndef __BUTTERFLY_UNIT_S2__
`define __BUTTERFLY_UNIT_S2__

module butterfly_unit_s2 #(parameter LENGTH = 32, WIDTH = 12)(
    input logic clk, rst,
    input logic signed [WIDTH-1:0] in_real, in_im,
    output logic signed [WIDTH-1:0] out_real, out_im
);
    logic[$clog2(LENGTH)-1:0] count;
    logic signed [WIDTH-1:0] d_in_real, d_in_im, d_out_real, d_out_im;
    logic signed [WIDTH-1:0] b_in1_real, b_in1_im, b_in2_real, b_in2_im, b_out1_real, b_out1_im, b_out2_real, b_out2_im;
    delay #(LENGTH / 2, WIDTH) d1(clk, rst, d_in_real, d_in_im, d_out_real, d_out_im);
    butterfly #(WIDTH) b1(b_in1_real, b_in1_im, b_in2_real, b_in2_im, b_out1_real, b_out1_im, b_out2_real, b_out2_im);
    
    logic[5:0] exp;
    logic signed [WIDTH-1:0] t_in_real, t_in_im, t_out_real, t_out_im;
    twiddle #(WIDTH) t1(exp, t_in_real, t_in_im, t_out_real, t_out_im);
    
    logic k;
    localparam exp_factor = 64 / LENGTH / 2;

    always_ff @(posedge clk, posedge rst) begin
        if(rst) begin
            count <= 0;
            k <= 0;
        end else begin
            count <= count + 1;
            k <= (count == ($clog2(LENGTH))'(LENGTH)) ? ~k : k;
        end
    end

    always_comb begin
        // butterfly takes in from delay and current input
        b_in1_real = d_out_real;
        b_in1_im = d_out_im;
        b_in2_real = in_real;
        b_in2_im = in_im;

        if(count < ($clog2(LENGTH))'(LENGTH / 2)) begin
            // delay holds input data
            d_in_real = in_real;
            d_in_im = in_im;

            // output from delay (stored second half of butterfly from previous cycle)
            // multiply by twiddle factor
            // ~k because it will be on the next butterfly section when outputting the previous stored data
            // will be 0 when LENGTH = 2
            exp = (6'(~k) + 6'(2)) * 6'(count % (LENGTH / 2)) * 6'(exp_factor);
            t_in_real = d_out_real;
            t_in_im = d_out_im;
            // output from multiplication
            out_real = t_out_real;
            out_im = t_out_im;
        end else begin
            // butterfly takes in from delay and current input
            // b_in1_real = d_out_real;
            // b_in1_im = d_out_im;
            // b_in2_real = in_real;
            // b_in2_im = in_im;
            // moved outside

            // delay holds second half of butterfly
            d_in_real = b_out2_real;
            d_in_im = b_out2_im;


            // first half of butterfly
            // multiply by twiddle factor
            exp = 6'(k) * 6'(count % (LENGTH / 2)) * 6'(exp_factor);
            t_in_real = b_out1_real;
            t_in_im = b_out1_im;
            // output from multiplication
            out_real = t_out_real;
            out_im = t_out_im;
        end
    end
endmodule

`endif
`default_nettype wire
