module rptr_empty #(parameter ADDRSIZE = 4) (
    output reg rempty,
    output [ADDRSIZE-1:0] raddr,
    output reg [ADDRSIZE :0] rptr,
    input [ADDRSIZE :0] rq2_wptr,
    input rinc, rclk, rrst_n
);
    reg [ADDRSIZE:0] rbin;
    wire [ADDRSIZE:0] rgraynext, rbinnext;

    // Binary counter ka logic
    always @(posedge rclk or negedge rrst_n)
        if (!rrst_n) {rbin, rptr} <= 0;
        else {rbin, rptr} <= {rbinnext, rgraynext};

    // Memory ka address binary se nikalta hai
    assign raddr = rbin[ADDRSIZE-1:0];
    assign rbinnext = rbin + (rinc & !rempty);
    
    // Binary ko Gray mein badalna (XOR magic)
    assign rgraynext = (rbinnext>>1) ^ rbinnext;

    // Empty condition check: Jab Read aur Write pointers ekdam same hon
    wire rempty_val = (rgraynext == rq2_wptr);

    always @(posedge rclk or negedge rrst_n)
        if (!rrst_n) rempty <= 1'b1;
        else rempty <= rempty_val;
endmodule
