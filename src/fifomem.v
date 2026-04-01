module fifomem #(parameter DATASIZE = 8, ADDRSIZE = 4) (
    input wclken, wfull, wclk,
    input [ADDRSIZE-1:0] waddr, raddr,
    input [DATASIZE-1:0] wdata,
    output [DATASIZE-1:0] rdata
);
    localparam DEPTH = 1 << ADDRSIZE;
    reg [DATASIZE-1:0] mem [0:DEPTH-1];

    assign rdata = mem[raddr];

    always @(posedge wclk)
        if (wclken && !wfull) mem[waddr] <= wdata;
endmodule
