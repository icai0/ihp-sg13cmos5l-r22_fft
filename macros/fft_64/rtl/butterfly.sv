`default_nettype none
`ifndef __BUTTERFLY__
`define __BUTTERFLY__
module butterfly #(parameter WIDTH = 12)(
    input logic signed [WIDTH-1:0] in1_real, in1_im, in2_real, in2_im,
    output logic signed [WIDTH-1:0] out1_real, out1_im, out2_real, out2_im
);
    logic signed [WIDTH:0] sum_real, sum_im, diff_real, diff_im;

    assign sum_real = (WIDTH+1)'(in1_real) + (WIDTH+1)'(in2_real);
    assign sum_im = (WIDTH+1)'(in1_im) + (WIDTH+1)'(in2_im);
    assign diff_real = (WIDTH+1)'(in1_real) - (WIDTH+1)'(in2_real);
    assign diff_im = (WIDTH+1)'(in1_im) - (WIDTH+1)'(in2_im);

    logic signed [WIDTH:0] sum_real_rnd, sum_im_rnd, diff_real_rnd, diff_im_rnd;
    // convergent rounding
    // original - shift - output
    // X00 - X0 - X0
    // X01 - X0 - X0
    // X10 - X1 - X1
    // X11 - X1 - (X+1)0
    assign sum_real_rnd = (sum_real >>> 1) + WIDTH'($signed({1'b0, sum_real[1] & sum_real[0]}));
    assign sum_im_rnd = (sum_im >>> 1) + WIDTH'($signed({1'b0, sum_im[1] & sum_im[0]}));
    assign diff_real_rnd = (diff_real >>> 1) + WIDTH'($signed({1'b0, diff_real[1] & diff_real[0]}));
    assign diff_im_rnd = (diff_im >>> 1) + WIDTH'($signed({1'b0, diff_im[1] & diff_im[0]}));

    function automatic logic signed [WIDTH-1:0] saturate(
        input logic signed [WIDTH:0] in
    );
        localparam logic signed [WIDTH-1:0] max = {1'b0, {(WIDTH-1){1'b1}}};
        localparam logic signed [WIDTH-1:0] min = {1'b1, {(WIDTH-1){1'b0}}};
        if(in > (WIDTH+1)'(max)) begin
            return max;
        end else if(in < (WIDTH+1)'(min)) begin
            return min;
        end else begin
            return in[WIDTH-1:0];
        end
    endfunction

    assign out1_real = saturate(sum_real_rnd);
    assign out1_im = saturate(sum_im_rnd);
    assign out2_real = saturate(diff_real_rnd);
    assign out2_im = saturate(diff_im_rnd);
endmodule


`endif
`default_nettype wire
