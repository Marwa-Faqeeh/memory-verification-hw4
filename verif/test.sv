

program automatic test(mem_if.TEST intf);

    import mem_pkg::*;

    Transaction write_q[$];
    Transaction read_q[$];

    logic [8:0] expected_assoc [logic [15:0]];

    initial begin

        intf.cb.write   <= 0;
        intf.cb.read    <= 0;
        intf.cb.data_in <= 0;
        intf.cb.address <= 0;

        @intf.cb;

        // Generate 6 transactions
        for (int i = 0; i < 6; i++) begin
            Transaction tr;
            tr = new();

            write_q.push_back(tr.copy());
            expected_assoc[tr.address] = {^tr.data_in, tr.data_in};
        end

        // Write 6 values
        foreach (write_q[i]) begin
            intf.cb.address <= write_q[i].address;
            intf.cb.data_in <= write_q[i].data_in;
            intf.cb.write   <= 1;
            intf.cb.read    <= 0;

            @intf.cb;

            intf.cb.write <= 0;
            @intf.cb;
        end

        // Read reverse order
        for (int i = 5; i >= 0; i--) begin
            Transaction tr;
            tr = write_q[i].copy();

            intf.cb.address <= tr.address;
            intf.cb.write   <= 0;
            intf.cb.read    <= 1;

            @intf.cb;          // memory reads here

            intf.cb.read <= 0;

            @intf.cb;          // data_out becomes stable here

            tr.data_out      = intf.cb.data_out;
            tr.expected_data = expected_assoc[tr.address];

            read_q.push_back(tr.copy());
        end

        // Check and print queue
        $display("----- data_read_queue -----");

        foreach (read_q[i]) begin
            $display("data_read_queue[%0d] = %h", i, read_q[i].data_out);
            read_q[i].check();
        end

        Transaction::print_error();

        $finish;
    end

endprogram
