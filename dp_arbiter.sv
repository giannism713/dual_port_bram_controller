module dp_arbiter #(
    parameter NUM_CPUS = 8
)(
    input  logic                clk                                             ,
    input  logic                reset                                           ,
    input  logic [NUM_CPUS-1:0] i_req_w_d                                       ,
    input  logic [NUM_CPUS-1:0] i_req_r_d                                       ,          
    output logic [NUM_CPUS-1:0] o_grant_w_d                                     ,
    output logic [NUM_CPUS-1:0] o_grant_r_d                                     ,

    output logic                                 o_en1_bram_d                   ,
    output logic                                 o_en2_bram_d                   ,
    output logic                                 o_w1_en_bram_d                 ,
    output logic                                 o_w2_en_bram_d                     
);

logic [$clog2(NUM_CPUS):0] last_granted_q;
logic [$clog2(NUM_CPUS):0] last_granted_d;

always_ff @(posedge clk) begin
    if(reset) begin
        last_granted_q <= 0;
    end else begin
        last_granted_q <= last_granted_d;
    end
end

int count;

always_comb begin
    o_grant_w_d = '0;
    o_grant_r_d = '0;
    
    
     o_en1_bram_d  = 0;    
     o_en2_bram_d  = 0;    
     o_w1_en_bram_d= 0;    
     o_w2_en_bram_d= 0;    
                   
    last_granted_d = last_granted_q;
    
    count = 0;
    
    for (int i = 0; i <= NUM_CPUS ; i++) begin
    
        int index = last_granted_q + i;

        if(index >= NUM_CPUS) begin
            index = index - NUM_CPUS - 1;
        end

        if (i_req_w_d[index]) begin
            if(count == 0) begin
                o_en1_bram_d = 1;
                o_w1_en_bram_d = 1;
            end else if(count == 1) begin
                o_en2_bram_d = 1;
                o_w2_en_bram_d = 1;
            end
            o_grant_w_d[index] = 1;
            last_granted_d = index + 1;
            count++;
        end
        
        if(i_req_r_d[index]) begin
            if(count == 0) begin
                o_en1_bram_d = 1;
            end else if(count == 1) begin
                o_en2_bram_d = 1;
            end
            o_grant_r_d[index] = 1;
            last_granted_d = index + 1;
            count++;        
        end

        // No need to break the loop, unless you want to limit to two grants
        if(count == 2) begin
            break;
        end

    end
end

endmodule
