module my_mem(mem_if.DUT intf);

    // memory: 9-bit (8 data + parity)
    logic [8:0] mem_array [logic [15:0]];

    always @(posedge intf.clk) begin

        // WRITE
        if (intf.write) begin
            mem_array[intf.address] <= {^intf.data_in, intf.data_in};
        end

        // READ
        else if (intf.read) begin
            intf.data_out <= mem_array[intf.address];
        end

    end

endmodule
