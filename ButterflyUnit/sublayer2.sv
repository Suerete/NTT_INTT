module sublayer2 (
	input logic signed [12:0] sub1,
	output logic [11:0] o_sub1
);
		localparam q = 3329;
		localparam q2 = 6658;
		
		always_comb begin
			if (sub1 >= q)
				o_sub1 = sub1 - q;
			else if (sub1 >= 0 && sub1 < q)
				o_sub1 = sub1;
			else if (sub1 >= -q && sub1 < 0)
				o_sub1 = sub1 + q;
			else
				o_sub1 = sub1 + q2;
		end
endmodule
