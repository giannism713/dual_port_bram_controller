/*******************************************************************************
 * CS220: Digital Circuit Lab
 * Computer Science Department
 * University of Crete
 * 
 * Date: 2024/02/05
 * Author: CS220 Instructors
 * Filename: rom_dp.sv
 * Description: This block generates configurable dual-ported ROM which is 
 *              pre-initialized with the contents of the given parameter file.
 *
 ******************************************************************************/

module dual_port_bram #(
    parameter int height  = 2048, // height meant
    parameter int width   = 16,
    parameter int asize   = 32
) (
    input  logic                     clk,

    // A port (Write)
    input  logic                     i_ena_d,
    input  logic                     i_wea_d,
    input  logic [0:width - 1]       i_addra_d,
    input  logic [0:width - 1]       i_dia_q,
    output logic [0:width - 1]       o_doa_q, // ?

    // B port (Read)
    input  logic                     i_enb_d,
    input  logic                     i_web_d,
    input  logic [0:asize - 1]       i_addrb_d,
    input  logic [0:width - 1]       i_dib_d, // ?
    output logic [0:width - 1]       o_dob_q
);

    logic [width - 1:0] ram [0:(height - 1)];

    // Port A operation: write to RAM and read from RAM
    always @(posedge clk) begin
        if (i_ena_d) begin
            if (i_wea_d)
                ram[i_addra_d] <= i_dia_q; // Write data 'dia' to address 'addra'
            o_doa_q <= ram[i_addra_d];   // Read data from address 'addra' to 'doa'
        end
    end

    // Port B operation: write to RAM and read from RAM
    always @(posedge clk) begin
        if (i_enb_d) begin // re
            if (i_web_d)
                ram[i_addrb_d] <= i_dib_d; // Write data 'dib' to address 'addrb'
            o_dob_q <= ram[i_addrb_d];    // Read data from address 'addrb' to 'dob'
        end
    end

endmodule
