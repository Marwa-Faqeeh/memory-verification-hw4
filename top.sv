module top;

    logic clk;

    initial clk = 0;
    always #50 clk = ~clk; // 10 MHz

    mem_if intf(clk);

    my_mem dut(intf);

    test t1(intf);

    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, top);
    end

endmodule
