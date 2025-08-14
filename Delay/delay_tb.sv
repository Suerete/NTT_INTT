`timescale 1ns/1ps

module delay_tb();
    // Inputs
    logic i_clk;
    logic i_rst;
    logic [11:0] u;
    
    // Output
    logic [11:0] uct;
    
    // Instantiate the Unit Under Test (UUT)
    delay uut (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .u(u),
        .uct(uct)
    );
    
    // Clock generation
    initial begin
        i_clk = 0;
        forever #5 i_clk = ~i_clk; // 100MHz clock (10ns period)
    end
    
    // Test stimulus
    initial begin
        // Initialize inputs
        i_rst = 1;
        u = 12'h000;
        
        // Apply reset
        #15;
        i_rst = 0;
        
        // Test case 1: Simple input
        u = 12'hABC;
        #10;
        $display("Time = %0t: Input = %h, Output = %h", $time, u, uct);
        
        // Test case 2: Change input
        #10;
        u = 12'h123;
        #10;
        $display("Time = %0t: Input = %h, Output = %h", $time, u, uct);
        
        // Test case 3: Another input
        #10;
        u = 12'h456;
        #20;
        $display("Time = %0t: Input = %h, Output = %h", $time, u, uct);
        
        // End simulation
        #50;
        $finish;
    end
endmodule