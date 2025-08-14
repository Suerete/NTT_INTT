module tb_sub_pipelined;

    logic         i_clk;
    logic         i_rst;
    logic [11:0]  u, t;
    logic [11:0]  o_sub;

    // Instantiate DUT
    sub dut (
        .i_clk (i_clk),
        .i_rst (i_rst),
        .u     (u),
        .t     (t),
        .o_sub (o_sub)
    );

    // Clock generation: 10ns period
    initial i_clk = 0;
    always #5 i_clk = ~i_clk;

    // Test vector struct
    typedef struct {
        logic [11:0] u;
        logic [11:0] t;
        logic [11:0] expected;
    } test_vec_t;

    test_vec_t test_vectors [0:7];

    // Expected output queue to align with pipeline latency
    logic [11:0] expected_queue [0:9];

    // Modulo subtraction function
    function logic [11:0] mod_sub(input signed [12:0] diff);
        if (diff < 0)
            return diff + 3329;
        else
            return diff;
    endfunction

    // Initialize test vectors
    initial begin
        test_vectors[0] = '{12'd0,     12'd0,     mod_sub(0 - 0)};
        test_vectors[1] = '{12'd100,   12'd50,    mod_sub(100 - 50)};
        test_vectors[2] = '{12'd50,    12'd100,   mod_sub(50 - 100)};
        test_vectors[3] = '{12'd0,     12'd1,     mod_sub(0 - 1)};
        test_vectors[4] = '{12'd4095,  12'd100,   mod_sub(4095 - 100)};
        test_vectors[5] = '{12'd3329,  12'd1,     mod_sub(3329 - 1)};
        test_vectors[6] = '{12'd2000,  12'd2000,  mod_sub(2000 - 2000)};
        test_vectors[7] = '{12'd100,   12'd4095,  mod_sub(100 - 4095)};
    end

    // Test procedure
    initial begin
        // Reset
        i_rst = 1;
        u     = 0;
        t     = 0;

        // Fill expected queue with X at start
        for (int i = 0; i < 10; i++)
            expected_queue[i] = 12'hXXX;

        repeat (2) @(posedge i_clk);
        i_rst = 0;

        // Apply inputs
        for (int i = 0; i < 8; i++) begin
            @(posedge i_clk);
            u <= test_vectors[i].u;
            t <= test_vectors[i].t;

            // Shift expected queue
            for (int j = 9; j > 0; j--)
                expected_queue[j] <= expected_queue[j-1];
            expected_queue[0] <= test_vectors[i].expected;
        end

        // Continue clock to drain pipeline
        repeat (5) begin
            @(posedge i_clk);
            for (int j = 9; j > 0; j--)
                expected_queue[j] <= expected_queue[j-1];
            expected_queue[0] <= 12'hXXX;
        end

        // Check outputs
        $display("Time | u    t    | o_sub | expected | Pass?");
        $display("-------------------------------------------");
        for (int k = 0; k < 10; k++) begin
            @(posedge i_clk);
            $display("%4t | %4d %4d | %5d | %8d | %s",
                     $time, u, t, o_sub, expected_queue[9],
                     (o_sub === expected_queue[9]) ? "YES" : "NO ");
        end

        $finish;
    end

endmodule
