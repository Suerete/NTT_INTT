`timescale 1ns/1ps

module tb_Exact_KRED;


  logic i_clk, i_rst;
  logic [23:0] C;
  logic [11:0] S;

  // Instantiation DUT
  Exact_KRED dut (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .C(C),
    .S(S)
  );

  // Clock generator: 10ns period
  always #5 i_clk = ~i_clk;


  initial begin
    $display("----- BẮT ĐẦU MÔ PHỎNG -----");
    $dumpfile("Exact_KRED.vcd");   
    $dumpvars(0, tb_Exact_KRED);


    i_clk = 1;
    i_rst = 1;
    C = 0;


    #20;
    i_rst = 0;
	 
	 C = 24'd0;
    #10;
    $display("C = %0d => S = %0d", C, S);
	 
	 C = 24'd1;
    #10;
    $display("C = %0d => S = %0d", C, S);
	 
	 C = 24'd2;
    #10;
    $display("C = %0d => S = %0d", C, S);
	 
	 C = 24'd3;
    #10;
    $display("C = %0d => S = %0d", C, S);
	 
	 C = 24'd4;
    #10;
    $display("C = %0d => S = %0d", C, S);





    // Test case 1: C = 3375
    C = 24'd3375;
    #10;
    $display("C = %0d => S = %0d", C, S);

    // Test case 2: C = 50000
    C = 24'd50000;
    #10;
    $display("C = %0d => S = %0d", C, S);

    // Test case 3: C = 7654321
    C = 24'd7654321;
    #10;
    $display("C = %0d => S = %0d", C, S);

    // Test case 4: C = 1
    C = 24'd16777210;
    #10;
    $display("C = %0d => S = %0d", C, S);
	 
    // Test case 5: C = 99999
    C = 24'd99999;
    #10;
    $display("C = %0d => S = %0d", C, S);

    // Test case 6: C = 3333
    C = 24'd1;
    #10;
    $display("C = %0d => S = %0d", C, S);	 

    C = 24'd0;
    #500;
    $display("C = %0d => S = %0d", C, S);

	 

    // Káº¿t thÃºc
    $display("----- KẾT THỨC MÔ PHỎNG -----");
    $finish;
  end

endmodule
