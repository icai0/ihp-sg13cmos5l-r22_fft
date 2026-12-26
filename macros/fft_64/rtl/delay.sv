`default_nettype none
`ifndef __DELAY__
`define __DELAY__

module delay #(parameter REG_LENGTH = 32, WIDTH = 12)(
    input logic clk, rst,
    input logic signed [WIDTH-1:0] in_real, in_im,
    output logic signed [WIDTH-1:0] out_real, out_im,
);
    logic signed [WIDTH-1:0] real_reg [0:REG_LENGTH-1];
    logic signed [WIDTH-1:0] im_reg [0:REG_LENGTH-1];

    always_ff @(posedge clk, posedge rst) begin
        if(rst) begin
            for(int i = 0; i < REG_LENGTH; i++) begin
                real_reg[i] <= 0;
                im_reg[i] <= 0;
            end
        end else begin
            for(int i = 1; i < REG_LENGTH; i++) begin
                real_reg[i] <= real_reg[i-1];
                im_reg[i] <= im_reg[i-1];
            end
            real_reg[0] <= in_real;
            im_reg[0] <= in_im;
        end
    end

    assign out_real = real_reg[REG_LENGTH-1];
    assign out_im = im_reg[REG_LENGTH-1];
endmodule

`endif
`default_nettype wire