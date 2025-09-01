module arbiter #(
    parameter NUM_CPUS = 8
)(
    input  logic                clk,
    input  logic                reset,
    input  logic [NUM_CPUS-1:0] i_req_d,     
    output logic [NUM_CPUS-1:0] o_grant_d, 
    output logic                en_bram_d
);

logic [$clog2(NUM_CPUS):0] last_granted_q;
logic [$clog2(NUM_CPUS):0] last_granted_d;

always_ff @(posedge clk) begin
    if(reset) begin
        last_granted_q <= 0;
    end else if(en_bram_d) begin
        last_granted_q <= last_granted_d;
    end
end

always_comb begin
    o_grant_d = '0;
    en_bram_d = 0;
    last_granted_d = last_granted_q;
    
    for (int i = 0; i <= NUM_CPUS ; i++) begin
        int index = last_granted_q + i;
        if(index >= NUM_CPUS) begin
            index = index - NUM_CPUS - 1;
        end
        if (i_req_d[index]) begin
            en_bram_d = 1;
            o_grant_d[index] = 1;
            last_granted_d = index + 1;
            break;
        end
    end
end

endmodule
