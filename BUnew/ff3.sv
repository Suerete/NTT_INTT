module ff3 (
		input logic i_clk,i_rst,
		input logic [12:0] sub, 
		input logic [11:0] o_add2, wgs2,
		output logic [12:0] sub1, 
		output logic [11:0] o_add3, wgs3
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					sub1 <= 13'd0;
					o_add3 <= 12'd0;
					wgs3 <= 12'd0;
					end
				else begin
					sub1 <= sub;
					o_add3 <= o_add2;
					wgs3 <= wgs2;
				end
			end
endmodule
