module axi4_assertions (
    input  logic         ACLK,
    input  logic         ARESETn,

    // Write Address Channel
    input  logic [15:0]  AWADDR,
    input  logic [7:0]   AWLEN,
    input  logic [2:0]   AWSIZE,
    input  logic         AWVALID,
    input  logic         AWREADY,

    // Write Data Channel
    input  logic [31:0]  WDATA,
    input  logic         WLAST,
    input  logic         WVALID,
    input  logic         WREADY,

    // Write Response Channel
    input  logic [1:0]   BRESP,
    input  logic         BVALID,
    input  logic         BREADY,

    // Read Address Channel
    input  logic [15:0]  ARADDR,
    input  logic [7:0]   ARLEN,
    input  logic [2:0]   ARSIZE,
    input  logic         ARVALID,
    input  logic         ARREADY,

    // Read Data Channel
    input  logic [31:0]  RDATA,
    input  logic [1:0]   RRESP,
    input  logic         RLAST,
    input  logic         RVALID,
    input  logic         RREADY,

    // Burst tracking signals from design
    input  logic [7:0]   write_burst_cnt,
    input  logic [7:0]   write_burst_len,
    input  logic [7:0]   read_burst_cnt,
    input  logic [7:0]   read_burst_len
);

    // ---------------------------------------------------------
    // Helper: 4KB Boundary Function (matches RTL)
    // ---------------------------------------------------------
    function automatic bit cross_4k_boundary_rtl(
        input logic [15:0] addr,
        input logic [7:0]  len,
        input logic [2:0]  size
    );
        cross_4k_boundary_rtl = ((addr & 16'hFFF) + (len << size)) > 16'hFFF;
    endfunction

    // ---------------------------------------------------------
    // 1. WVALID, BVALID, RVALID must remain asserted until READY
    // ---------------------------------------------------------
    property hold_valid_until_ready(valid, ready);
        @(posedge ACLK) disable iff(!ARESETn)
            valid |-> valid until ready;
    endproperty

    assert property (hold_valid_until_ready(BVALID,  BREADY));
    assert property (hold_valid_until_ready(RVALID,  RREADY));

    // ---------------------------------------------------------
    // 2. BVALID occurs after last write beat
    // ---------------------------------------------------------
    assert property (@(posedge ACLK) disable iff(!ARESETn)
        $rose(BVALID) |-> $past(WVALID && WREADY && WLAST));

    // ---------------------------------------------------------
    // 3. Write burst must not cross 4KB boundary
    // ---------------------------------------------------------
    assert property (@(posedge ACLK) disable iff(!ARESETn)
        AWVALID && AWREADY |-> !cross_4k_boundary_rtl(AWADDR, AWLEN, AWSIZE));

    // ---------------------------------------------------------
    // 4. Read burst must not cross 4KB boundary
    // ---------------------------------------------------------
    assert property (@(posedge ACLK) disable iff(!ARESETn)
        ARVALID && ARREADY |-> !cross_4k_boundary_rtl(ARADDR, ARLEN, ARSIZE));

    // ---------------------------------------------------------
    // 5. Memory range check (0..MEMORY_DEPTH-1)
    // ---------------------------------------------------------
    parameter MEMORY_DEPTH = 1024;

    assert property (@(posedge ACLK) disable iff(!ARESETn)
        AWVALID && AWREADY |-> ((AWADDR >> 2) < MEMORY_DEPTH));

    assert property (@(posedge ACLK) disable iff(!ARESETn)
        ARVALID && ARREADY |-> ((ARADDR >> 2) < MEMORY_DEPTH));

endmodule
