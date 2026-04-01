module async_fifo #(parameter DSIZE = 8, ASIZE = 4) (
    input [DSIZE-1:0] wdata,
    input winc, wclk, wrst_n,
    input rinc, rclk, rrst_n,
    output [DSIZE-1:0] rdata,
    output wfull,
    output rempty
);
    wire [ASIZE-1:0] waddr, raddr;
    wire [ASIZE:0] wptr, rptr, wq2_rptr, rq2_wptr;

    // 1. Synchronizers: Read-to-Write aur Write-to-Read
    sync_r2w #(ASIZE) sync_r2w (wq2_rptr, rptr, wclk, wrst_n);
    sync_w2r #(ASIZE) sync_w2r (rq2_wptr, wptr, rclk, rrst_n);

    // 2. Memory Block
    fifomem #(DSIZE, ASIZE) fifomem (winc, wfull, wclk, waddr, raddr, wdata, rdata);

    // 3. Read Pointer & Empty Logic
    rptr_empty #(ASIZE) rptr_empty (rempty, raddr, rptr, rq2_wptr, rinc, rclk, rrst_n);

    // 4. Write Pointer & Full Logic
    wptr_full #(ASIZE) wptr_full (wfull, waddr, wptr, wq2_rptr, winc, wclk, wrst_n);

`ifdef COCOTB_SIM
    initial begin
        $dumpfile("fifo_waves.vcd");
        $dumpvars(0, async_fifo);
        #1;
    end
    `endif
endmodule
