`timescale 1ns/1ps

module BU_tb;
    // Inputs
    logic i_clk, i_rst;
    logic [11:0] u, t, w;
    logic [1:0] sel;
    
    // Outputs
    logic [11:0] s0, s1;
    
    // Instantiate the BU module
    BU dut (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .u(u),
        .t(t),
        .w(w),
        .sel(sel),
        .s0(s0),
        .s1(s1)
    );
    
    // Clock generation
    initial begin
        i_clk = 1;
        forever #5 i_clk = ~i_clk; // 100MHz clock
    end
    
    // Test procedure
    initial begin
        // Initialize inputs
        i_rst = 1;
        u = 0;
        t = 0;
        w = 0;
        sel = 0;
        
        // Reset the module
        #25;
        i_rst = 0;
        #15;
        
        // Test case 1: NTT operation (sel = 00)
        $display("Test Case 1: NTT Operation");
        sel = 2'b00;
        u = 12'd123;
        t = 12'd456;
        w = 12'd789;
        #10;
		  sel = 2'b00;
        u = 12'd1242;
        t = 12'd987;
        w = 12'd918;
        #10;
		  sel = 2'b00;
        u = 12'd976;
        t = 12'd615;
        w = 12'd3999;
        #10;
      
        $display("Input: u=%h, t=%h, w=%h", u, t, w);
        $display("Output: s0=%h, s1=%h", s0, s1);
        #200;
        
        // Add more test cases as needed
        
        $display("\nAll tests completed");
        $finish;
    end
    
    // Monitor changes
    initial begin
        $monitor("At time %t: sel=%b, u=%h, t=%h, w=%h -> s0=%h, s1=%h", 
                 $time, sel, u, t, w, s0, s1);
    end
    
    // VCD dump for waveform viewing
    initial begin
        $dumpfile("BU_waveform.vcd");
        $dumpvars(0, BU_tb);
    end
endmodule