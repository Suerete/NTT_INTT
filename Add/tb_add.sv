module tb_add;

    logic         i_clk;
    logic         i_rst;
    logic [11:0]  u, t;
    logic [11:0]  o_add;

    // Instantiate the DUT
    add dut (
        .i_clk  (i_clk),
        .i_rst  (i_rst),
        .u      (u),
        .t      (t),
        .o_add  (o_add)
    );

    // Clock generation
    initial i_clk = 0;
    always #5 i_clk = ~i_clk;  // 10ns period

    // Test vectors
    typedef struct {
        logic [11:0] u;
        logic [11:0] t;
    } vector_t;

    vector_t test_vectors [0:7];
    logic [11:0] expected [0:7];

    // Expected: (u + t) mod 3329
    function automatic logic [11:0] mod_add(input logic [12:0] val);
        if (val >= 6658)
            return val - 6658;
        else if (val >= 3329)
            return val - 3329;
        else
            return val;
    endfunction

    initial begin
        // Initialize inputs
        i_rst = 1;
        u = 0;
        t = 0;

        // Wait for 2 clocks then release reset
        repeat (2) @(posedge i_clk);
        i_rst = 0;

        // Define test vectors
        test_vectors[0] = '{12'd0,    12'd0};     // 0 + 0 = 0
        test_vectors[1] = '{12'd100,  12'd200};   // 300
        test_vectors[2] = '{12'd3000, 12'd200};   // 3200
        test_vectors[3] = '{12'd3300, 12'd100};   // 3400 -> mod 3329
        test_vectors[4] = '{12'd4000, 12'd4000};  // 8000 -> mod
        test_vectors[5] = '{12'd3328, 12'd1};     // 3329 -> mod
        test_vectors[6] = '{12'd2000, 12'd5000};  // 7000 -> mod
        test_vectors[7] = '{12'd4095, 12'd4095};  // 8190 -> max value

        // Compute expected results
        for (int i = 0; i < 8; i++) begin
            expected[i] = mod_add(test_vectors[i].u + test_vectors[i].t);
        end

        // Apply test vectors
        for (int i = 0; i < 8; i++) begin
            @(posedge i_clk);
            u <= test_vectors[i].u;
            t <= test_vectors[i].t;
        end

        // Wait for pipeline to flush
        repeat (5) @(posedge i_clk);
        $display("Test Results:");
        for (int i = 0; i < 8; i++) begin
            $display("Test %0d: u=%0d, t=%0d, expected=%0d, o_add=%0d",
                     i, test_vectors[i].u, test_vectors[i].t, expected[i], o_add);
        end

        $finish;
    end
endmodule
