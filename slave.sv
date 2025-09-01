`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/23/2024 01:48:47 PM
// Design Name: 
// Module Name: slave
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module slave#(
    parameter int NUM_CPUS = 8,
    parameter int ADDR_WIDTH = 32,
    parameter int DATA_WIDTH = 32
)(
    input  logic                     clk                                        ,
    input  logic                     reset                                      ,

    input  logic  [NUM_CPUS - 1:0][0:ADDR_WIDTH - 1] LMB_ABus                   ,
    input  logic  [NUM_CPUS - 1:0]                   LMB_AddrStrobe             ,
    input  logic  [NUM_CPUS - 1:0][0:3]              LMB_BE                     ,
    output logic  [NUM_CPUS - 1:0]                   SI_CE                      ,
    output logic  [NUM_CPUS - 1:0][0:DATA_WIDTH - 1] SI_DBus                    ,
    input  logic  [NUM_CPUS - 1:0]                   LMB_ReadStrobe             ,
    output logic  [NUM_CPUS - 1:0]                    SI_Ready                  ,
    input  logic  [NUM_CPUS - 1:0]                    LMB_Rst                   ,
    output logic  [NUM_CPUS - 1:0]                    SI_UE                     ,
    output logic  [NUM_CPUS - 1:0]                    SI_Wait                   ,
    input  logic  [NUM_CPUS - 1:0][0:DATA_WIDTH - 1] LMB_WriteDBus              ,
    input  logic  [NUM_CPUS - 1:0]                   LMB_WriteStrobe            ,



    input  logic  [NUM_CPUS - 1:0]               i_grant_w_d                    ,
    output logic  [NUM_CPUS - 1:0]               o_req_w_d                      ,
    output logic  [0:ADDR_WIDTH - 1]             o_address_1_d                  ,
    output logic  [0:DATA_WIDTH - 1]             o_data_w1_d                    ,
    output logic  [0:DATA_WIDTH - 1]             o_data_w2_d                    ,

    input  logic  [NUM_CPUS - 1:0]               i_grant_r_d                    ,
    output logic  [NUM_CPUS - 1:0]               o_req_r_d                      ,
    output logic  [0:ADDR_WIDTH - 1]             o_address_2_d                  ,
    input  logic  [0:DATA_WIDTH - 1]             i_data_r1_d                    ,
    input  logic  [0:DATA_WIDTH - 1]             i_data_r2_d                     

    );
    



// Store the Read Responses and last Read Granted
logic [NUM_CPUS - 1:0] last_granted1_q;
always_ff @(posedge clk) begin
    if (reset) begin
        last_granted1_q <= 15;
    end else begin
            // Iterate through i_grant_r_d signals to find the index of the granted request
            for (int i = 0; i < NUM_CPUS; i++) begin
                if (i_grant_r_d[i] || i_grant_w_d[i]) begin
                    last_granted1_q <= i;
                    break;
                end
            end
    end
end

// Store the Read Responses and last Read Granted
logic [NUM_CPUS - 1:0] last_granted2_q;
always_ff @(posedge clk) begin
    if (reset) begin
        last_granted2_q <= 15;
    end else begin
            // Iterate through i_grant_r_d signals to find the index of the granted request
            for (int i = 0; i < NUM_CPUS; i++) begin
                if (i_grant_r_d[i] || i_grant_w_d[i]) begin
                    last_granted2_q <= i;
                end
            end
    end
end

int flag;

// Generate blocks for handling multiple CPU ADDR_WIDTH
always_comb begin
    flag = 0;
    for (int i = 0; i < NUM_CPUS; i = i + 1) begin       
             // Default values
            SI_CE[i] = 0;
            SI_DBus[i] = 0;
            SI_Ready[i] = 0;
            SI_UE[i] = 0;
            SI_Wait[i] = 0;

            o_req_w_d[i] = LMB_AddrStrobe[i] && LMB_WriteStrobe[i];
            o_req_r_d[i] = LMB_AddrStrobe[i] && LMB_ReadStrobe[i];
            
            if(i_grant_w_d[i]) begin
                if(flag == 0) begin
                    o_address_1_d = LMB_ABus[i];
                    o_data_w1_d = LMB_WriteDBus[i];
                    flag = 1;
                end else if(flag == 1) begin
                    o_address_2_d = LMB_ABus[i];
                    o_data_w2_d = LMB_WriteDBus[i];
                end
            end else if(i_grant_r_d[i]) begin
                if(flag == 0) begin
                    o_address_1_d = LMB_ABus[i];
                    flag = 1;
                end else if(flag == 1) begin
                    o_address_2_d = LMB_ABus[i];
                end
            end


            // Handle the data response for granted reads
            if (last_granted1_q == i) begin
                SI_CE[i]      = 0;
                SI_UE[i]      = 0;
                SI_DBus[i]    = i_data_r1_d;
                SI_Ready[i]   = 1;
                SI_Wait[i]    = 0;
            end else if (last_granted2_q == i) begin
                SI_CE[i]      = 0;
                SI_UE[i]      = 0;
                SI_DBus[i]    = i_data_r2_d;
                SI_Ready[i]   = 1;
                SI_Wait[i]    = 0;
            end

        end
    end


endmodule