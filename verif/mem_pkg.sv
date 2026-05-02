
package mem_pkg;

    class Transaction;

        rand logic [15:0] address;
        rand logic [7:0]  data_in;

        logic [8:0] data_out;
        logic [8:0] expected_data;

        static int error = 0;

        function new();
            address = $urandom_range(16'hFFFF, 16'h0000);
            data_in  = $urandom_range(8'hFF, 8'h00);
        endfunction

        function void print_data_out();
            $display("Time=%0t data_out=%h", $time, data_out);
        endfunction

        static function void print_error();
            $display("Time=%0t error = %0d", $time, error);
        endfunction

        function void check();
            if (data_out !== expected_data) begin
                error++;
                $display("ERROR Time=%0t addr=%h expected=%h got=%h",
                         $time, address, expected_data, data_out);
            end
        endfunction

        function Transaction copy();
            Transaction t;
            t = new();
            t.address       = this.address;
            t.data_in       = this.data_in;
            t.data_out      = this.data_out;
            t.expected_data = this.expected_data;
            return t;
        endfunction

    endclass

  endpackage
