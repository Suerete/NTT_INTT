module layer3 (
	input logic signed [15:0] C6,
	output logic [11:0] S6
);
	logic [11:0] S_pre;
	localparam int q = 3329;
	
	always_comb begin
			if (C6 >= q)
            S_pre = C6 - q;
			else if (C6 < 0)
            S_pre = C6 + q;
			else
            S_pre = C6;
				
			S6 = S_pre[11:0]; // Truncate to 12-bit result
			end

endmodule
