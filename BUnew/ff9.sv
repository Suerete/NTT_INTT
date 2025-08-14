module ff9 (
		input logic i_clk,i_rst,
		input logic [11:0] uct4, o_addgs4,
		input logic [11:0] S6,
		output logic [11:0] uct5, o_addgs5,
		output logic [11:0] S
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					uct5 		 <= 12'd0;
					o_addgs5  <= 12'd0;
					S 			 <= 12'd0;
					end
				else begin
					uct5 			<= uct4;
					o_addgs5 	<= o_addgs4;
					S	 			<= S6;
				end
			end	
			
endmodule
