interface mem_if(input logic clk);

    // signals
    logic write;
    logic read;
    logic [7:0]  data_in;
    logic [15:0] address;
    logic [8:0]  data_out;

    // ======================================
    // Checker: prevent read & write together
    // ======================================
    always @(posedge clk) begin
        if (write && read)
            $display("ERROR @%0t: read and write are both 1!", $time);
    end

    // ======================================
    // Clocking block (used by testbench only)
    // ======================================
    clocking cb @(posedge clk);
        output write;
        output read;
        output data_in;
        output address;
        input  data_out;
    endclocking

    // ======================================
    // Modport for DUT (NO clocking block here)
    // ======================================
    modport DUT (
        input  clk,
        input  write,
        input  read,
        input  data_in,
        input  address,
        output data_out
    );

    // ======================================
    // Modport for TEST (uses clocking block)
    // ======================================
    modport TEST (
        clocking cb
    );

endinterface
