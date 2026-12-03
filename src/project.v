/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_deco7seg (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
    
);
    
    reg [6:0] seg; // Declaracion del espacio del segmento
    always @(*) 
        begin
            case (ui_in[3:0])
                4'd0: seg = 7'b0111111; // Numero 0
                4'd1: seg = 7'b0000110; // Numero 1
                4'd2: seg = 7'b1011011; // Numero 2
                4'd3: seg = 7'b1001111; // Numero 3
                4'd4: seg = 7'b1100110; // Numero 4
                4'd5: seg = 7'b1101101; // Numero 5
                4'd6: seg = 7'b1111101; // NUmero 6
                4'd7: seg = 7'b0000111; // NUmero 7
                4'd8: seg = 7'b1111111; // NUmero 8
                4'd9: seg = 7'b1101111; // NUmero 9
                default: seg = 7'b1000000; // Caso excedente -
            endcase
        end
    assign uo_out [6:0] = seg;
    assign uo_out [7] = 1'b0;
    assign uio_out = 8'b0;
    assign uio_oe = 8'b0;

    wire _unsed = &(ena, clk, rst_n, ui_in[7:4], uio_in) // Listado de puerto sin utilizar 
/*
  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out  = ui_in + uio_in;  // Example: ou_out is the sum of ui_in and uio_in
  assign uio_out = 0;
  assign uio_oe  = 0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, 1'b0};
*/
    
endmodule
