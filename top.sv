module top_module #(
    parameter NUM_CPUS  = 8, 
    parameter ADDR_WIDTH = 32, 
    parameter DATA_WIDTH = 32
)(
    ////////////////////////////////
    input  logic                   clk,
    input  logic                   reset,
    ////////////////////////////////
    input  logic [ADDR_WIDTH-1:0]  LMB_ABus0,
    input  logic                   LMB_AddrStrobe0,
    input  logic [3:0]             LMB_BE0,
    output logic [0:0]             SI_CE0,
    output logic [DATA_WIDTH-1:0]  SI_DBus0,
    input  logic                   LMB_ReadStrobe0,
    output logic [0:0]             SI_Ready0,
    input  logic                   LMB_Rst0,
    output logic [0:0]             SI_UE0,
    output logic [0:0]             SI_Wait0,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus0,
    input  logic                   LMB_WriteStrobe0,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus1,
    input  logic                   LMB_AddrStrobe1,
    input  logic [3:0]             LMB_BE1,
    output logic [0:0]             SI_CE1,
    output logic [DATA_WIDTH-1:0]  SI_DBus1,
    input  logic                   LMB_ReadStrobe1,
    output logic [0:0]             SI_Ready1,
    input  logic                   LMB_Rst1,
    output logic [0:0]             SI_UE1,
    output logic [0:0]             SI_Wait1,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus1,
    input  logic                   LMB_WriteStrobe1,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus2,
    input  logic                   LMB_AddrStrobe2,
    input  logic [3:0]             LMB_BE2,
    output logic [0:0]             SI_CE2,
    output logic [DATA_WIDTH-1:0]  SI_DBus2,
    input  logic                   LMB_ReadStrobe2,
    output logic [0:0]             SI_Ready2,
    input  logic                   LMB_Rst2,
    output logic [0:0]             SI_UE2,
    output logic [0:0]             SI_Wait2,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus2,
    input  logic                   LMB_WriteStrobe2,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus3,
    input  logic                   LMB_AddrStrobe3,
    input  logic [3:0]             LMB_BE3,
    output logic [0:0]             SI_CE3,
    output logic [DATA_WIDTH-1:0]  SI_DBus3,
    input  logic                   LMB_ReadStrobe3,
    output logic [0:0]             SI_Ready3,
    input  logic                   LMB_Rst3,
    output logic [0:0]             SI_UE3,
    output logic [0:0]             SI_Wait3,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus3,
    input  logic                   LMB_WriteStrobe3,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus4,
    input  logic                   LMB_AddrStrobe4,
    input  logic [3:0]             LMB_BE4,
    output logic [0:0]             SI_CE4,
    output logic [DATA_WIDTH-1:0]  SI_DBus4,
    input  logic                   LMB_ReadStrobe4,
    output logic [0:0]             SI_Ready4,
    input  logic                   LMB_Rst4,
    output logic [0:0]             SI_UE4,
    output logic [0:0]             SI_Wait4,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus4,
    input  logic                   LMB_WriteStrobe4,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus5,
    input  logic                   LMB_AddrStrobe5,
    input  logic [3:0]             LMB_BE5,
    output logic [0:0]             SI_CE5,
    output logic [DATA_WIDTH-1:0]  SI_DBus5,
    input  logic                   LMB_ReadStrobe5,
    output logic [0:0]             SI_Ready5,
    input  logic                   LMB_Rst5,
    output logic [0:0]             SI_UE5,
    output logic [0:0]             SI_Wait5,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus5,
    input  logic                   LMB_WriteStrobe5,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus6,
    input  logic                   LMB_AddrStrobe6,
    input  logic [3:0]             LMB_BE6,
    output logic [0:0]             SI_CE6,
    output logic [DATA_WIDTH-1:0]  SI_DBus6,
    input  logic                   LMB_ReadStrobe6,
    output logic [0:0]             SI_Ready6,
    input  logic                   LMB_Rst6,
    output logic [0:0]             SI_UE6,
    output logic [0:0]             SI_Wait6,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus6,
    input  logic                   LMB_WriteStrobe6,

    input  logic [ADDR_WIDTH-1:0]  LMB_ABus7,
    input  logic                   LMB_AddrStrobe7,
    input  logic [3:0]             LMB_BE7,
    output logic [0:0]             SI_CE7,
    output logic [DATA_WIDTH-1:0]  SI_DBus7,
    input  logic                   LMB_ReadStrobe7,
    output logic [0:0]             SI_Ready7,
    input  logic                   LMB_Rst7,
    output logic [0:0]             SI_UE7,
    output logic [0:0]             SI_Wait7,
    input  logic [DATA_WIDTH-1:0]  LMB_WriteDBus7,
    input  logic                   LMB_WriteStrobe7
);

///////////////////// Instantiate Slave ///////////////////////////////////////////////////////////////////////////////////////////////////////////
slave #(NUM_CPUS) s (
    .clk               (clk                ),
    .reset             (reset              ),
    
    .LMB_ABus       ({LMB_ABus7,        LMB_ABus6,        LMB_ABus5,        LMB_ABus4,        LMB_ABus3,        LMB_ABus2,        LMB_ABus1,        LMB_ABus0}),
    .LMB_AddrStrobe ({LMB_AddrStrobe7,  LMB_AddrStrobe6,  LMB_AddrStrobe5,  LMB_AddrStrobe4,  LMB_AddrStrobe3,  LMB_AddrStrobe2,  LMB_AddrStrobe1,  LMB_AddrStrobe0}),
    .LMB_BE         ({LMB_BE7,          LMB_BE6,          LMB_BE5,          LMB_BE4,          LMB_BE3,          LMB_BE2,          LMB_BE1,          LMB_BE0}),
    .SI_CE          ({SI_CE7,           SI_CE6,           SI_CE5,           SI_CE4,           SI_CE3,           SI_CE2,           SI_CE1,           SI_CE0}),
    .SI_DBus        ({SI_DBus7,         SI_DBus6,         SI_DBus5,         SI_DBus4,         SI_DBus3,         SI_DBus2,         SI_DBus1,         SI_DBus0}),
    .LMB_ReadStrobe ({LMB_ReadStrobe7,  LMB_ReadStrobe6,  LMB_ReadStrobe5,  LMB_ReadStrobe4,  LMB_ReadStrobe3,  LMB_ReadStrobe2,  LMB_ReadStrobe1,  LMB_ReadStrobe0}),
    .SI_Ready       ({SI_Ready7,        SI_Ready6,        SI_Ready5,        SI_Ready4,        SI_Ready3,        SI_Ready2,        SI_Ready1,        SI_Ready0}),
    .LMB_Rst        ({LMB_Rst7,         LMB_Rst6,         LMB_Rst5,         LMB_Rst4,         LMB_Rst3,         LMB_Rst2,         LMB_Rst1,         LMB_Rst0}),
    .SI_UE          ({SI_UE7,           SI_UE6,           SI_UE5,           SI_UE4,           SI_UE3,           SI_UE2,           SI_UE1,           SI_UE0}),
    .SI_Wait        ({SI_Wait7,         SI_Wait6,         SI_Wait5,         SI_Wait4,         SI_Wait3,         SI_Wait2,         SI_Wait1,         SI_Wait0}),
    .LMB_WriteDBus  ({LMB_WriteDBus7,   LMB_WriteDBus6,   LMB_WriteDBus5,   LMB_WriteDBus4,   LMB_WriteDBus3,   LMB_WriteDBus2,   LMB_WriteDBus1,   LMB_WriteDBus0}),
    .LMB_WriteStrobe({LMB_WriteStrobe7, LMB_WriteStrobe6, LMB_WriteStrobe5, LMB_WriteStrobe4, LMB_WriteStrobe3, LMB_WriteStrobe2, LMB_WriteStrobe1, LMB_WriteStrobe0}),

    .i_grant_w_d        (arbiter_w_grant     ), 
    .o_req_w_d          (arbiter_w_req       ),   
    .o_address_1_d      (bram_1_address      ),
    .o_data_w1_d        (bram_w1_data        ),
    .o_data_w2_d        (bram_w2_data        ),
    
    .i_grant_r_d        (arbiter_r_grant     ), 
    .o_req_r_d          (arbiter_r_req       ),   
    .o_address_2_d      (bram_2_address      ),
    .i_data_r1_d        (bram_r1_data        ),
    .i_data_r2_d        (bram_r2_data        )


);

///////////////////// Instantiate Arbiters ///////////////////////////////////////////////////////////////////////////////////////////////////////////

// Write Signals
    // logic w_en_bram;
    logic [NUM_CPUS-1:0] arbiter_w_grant;
    logic [NUM_CPUS-1:0] arbiter_w_req;
    
    // arbiter #(NUM_CPUS) arbiter_w (
    //     .clk         (clk              ),
    //     .reset       (reset            ),
    //     .i_req_d     (arbiter_w_req    ),
    //     .o_grant_d   (arbiter_w_grant  ),
    //     .en_bram_d   (w_en_bram        )
    // );
    
// Read Signals
    // logic r_en_bram;
    logic [NUM_CPUS-1:0] arbiter_r_grant;
    logic [NUM_CPUS-1:0] arbiter_r_req;
    
    // arbiter #(NUM_CPUS) arbiter_r (
    //     .clk         (clk              ),
    //     .reset       (reset            ),
    //     .i_req_d     (arbiter_r_req    ),
    //     .o_grant_d   (arbiter_r_grant  ),
    //     .en_bram_d   (r_en_bram        )
    // );


    dp_arbiter #(NUM_CPUS) arbiter_dual_port (
        .clk           (clk                 ),
        .reset         (reset               ),
        .i_req_w_d     (arbiter_w_req       ),
        .i_req_r_d     (arbiter_r_req       ),
        .o_grant_w_d   (arbiter_w_grant     ),
        .o_grant_r_d   (arbiter_r_grant     ),

        .o_en1_bram_d   (en1_bram           ),
        .o_en2_bram_d   (en2_bram           ),
        .o_w1_en_bram_d (w1_en_bram         ),
        .o_w2_en_bram_d (w2_en_bram         )
    );
///////////////////// Instantiate BRAM  ///////////////////////////////////////////////////////////////////////////////////////////////////////////
    logic en1_bram;
    logic w1_en_bram;
    logic [0:ADDR_WIDTH-1] bram_1_address;
    logic [0:DATA_WIDTH-1] bram_w1_data;
    logic [0:DATA_WIDTH-1] bram_w2_data;
    
    logic en2_bram;
    logic w2_en_bram;
    logic [0:ADDR_WIDTH-1] bram_2_address;
    logic [0:DATA_WIDTH-1] bram_r1_data;
    logic [0:DATA_WIDTH-1] bram_r2_data;
    
    // Instantiate BRAM
    dual_port_bram #(
        .height(2048),
        .width(DATA_WIDTH),
        .asize(ADDR_WIDTH)
    ) bram_inst (
        .clk         (clk               ),
        .i_ena_d     (en1_bram          ),     
        .i_wea_d     (w1_en_bram        ),     
        .i_addra_d   (bram_1_address    ),   
        .i_dia_q     (bram_w1_data      ),     
        .o_doa_q     (bram_r1_data      ), // ?
                     
        .i_enb_d     (en2_bram          ),     
        .i_web_d     (w2_en_bram        ),     
        .i_addrb_d   (bram_2_address    ),   
        .i_dib_d     (bram_w2_data      ), // ?
        .o_dob_q     (bram_r2_data      )      
    );

endmodule