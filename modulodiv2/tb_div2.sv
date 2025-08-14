`timescale 1ns/1ps

module tb_div2();
    // Inputs
    reg i_clk;
    reg i_rst;
    reg [11:0] x;
    
    // Outputs
    wire [11:0] y;
    
    // Instantiate the Unit Under Test (UUT)
    div2 uut (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .x(x),
        .y(y)
    );
    
    // Clock generation
    always begin
        #5 i_clk = ~i_clk;
    end
    
    // Reset and stimulus
    initial begin
        // Initialize inputs
        i_clk = 0;
        i_rst = 1;
        x = 0;
        
        // Apply reset
        #15 i_rst = 0;
        
        // Test cases
        // Test 1: Simple division
        x = 12'h100; // 256
        #10;
        $display("Time=%0t: Input=%h, Output=%h (Expected after pipeline delay)", $time, x, y);
        
        // Test 2: Another value
        #10 x = 12'h200; // 512
        #10;
        $display("Time=%0t: Input=%h, Output=%h (Expected after pipeline delay)", $time, x, y);
        
        // Test 3: Odd number
        #10 x = 12'h1FF; // 511
        #10;
        $display("Time=%0t: Input=%h, Output=%h (Expected after pipeline delay)", $time, x, y);
        
        // Test 4: Maximum value
        #10 x = 12'hFFF; // 4095
        #10;
        $display("Time=%0t: Input=%h, Output=%h (Expected after pipeline delay)", $time, x, y);
        
        // Test 5: Minimum value
        #10 x = 12'h001; // 1
        #10;
        $display("Time=%0t: Input=%h, Output=%h (Expected after pipeline delay)", $time, x, y);
        
        // Wait for pipeline to flush
        #50;
        
        // End simulation
        $display("Simulation finished");
        $finish;
    end
    
    // Monitor to track all changes
    initial begin
        $monitor("Time=%0t: clk=%b, rst=%b, x=%h, y=%h", $time, i_clk, i_rst, x, y);
    end
    
    // Create a VCD file for waveform viewing
    initial begin
        $dumpfile("div2_waveform.vcd");
        $dumpvars(0, tb_div2);
    end
endmodule