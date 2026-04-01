module sync_w2r #(parameter ADDRSIZE = 4) (
    output reg [ADDRSIZE:0] rq2_wptr, // Read clock domain mein synchronized write pointer
    input [ADDRSIZE:0] wptr,          // Asli Write pointer (Write domain se)
    input rclk, rrst_n
);
    reg [ADDRSIZE:0] rq1_wptr;

    // 2-stage Flip-Flop Synchronizer
    always @(posedge rclk or negedge rrst_n) begin
        if (!rrst_n) 
            {rq2_wptr, rq1_wptr} <= 0;
        else 
            {rq2_wptr, rq1_wptr} <= {rq1_wptr, wptr};
    end
  endmodule
