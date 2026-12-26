`default_nettype none
`ifndef __BUTTERFLY_UNIT_S1__
`define __BUTTERFLY_UNIT_S1__

module butterfly_unit_s1 #(parameter LENGTH = 64, WIDTH = 12)(
    input logic clk, rst,
    input logic signed [WIDTH-1:0] in_real, in_im,
    output logic signed [WIDTH-1:0] out_real, out_im
);
    logic[$clog2(LENGTH)-1:0] count;
    logic signed [WIDTH-1:0] d_in_real, d_in_im, d_out_real, d_out_im;
    logic signed [WIDTH-1:0] b_in1_real, b_in1_im, b_in2_real, b_in2_im, b_out1_real, b_out1_im, b_out2_real, b_out2_im;
    delay #(LENGTH / 2, WIDTH) d1(clk, rst, d_in_real, d_in_im, d_out_real, d_out_im);
    butterfly #(WIDTH) b1(b_in1_real, b_in1_im, b_in2_real, b_in2_im, b_out1_real, b_out1_im, b_out2_real, b_out2_im);

    always_ff @(posedge clk, posedge rst) begin
        if(rst) begin
            count <= 0;
        end else begin
            count <= count + 1;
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
            out_real = d_out_real;
            out_im = d_out_im;
        end else begin
            // butterfly takes in from delay and current input
            // b_in1_real = d_out_real;
            // b_in1_im = d_out_im;
            // b_in2_real = in_real;
            // b_in2_im = in_im;
            // moved outside

            // delay holds second half of butterfly
            if(count >= ($clog2(LENGTH))'(LENGTH / 4 * 3)) begin
                // multiply by -j
                d_in_real = b_out2_im;
                // prevent error in case b_out2_real is at minimum
                d_in_im = (b_out2_real == {1'b1, {(WIDTH-1){1'b0}}}) ? {1'b0, {(WIDTH-1){1'b1}}} : b_out2_real * -1;
            end else begin
                d_in_real = b_out2_real;
                d_in_im = b_out2_im;
            end

            // output first half of butterfly
            out_real = b_out1_real;
            out_im = b_out1_im;
        end
    end
endmodule

`endif
`default_nettype wire
