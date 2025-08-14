module addlayer2 (
		input logic [12:0] sum2,
		output logic [11:0] o_add1
);
		localparam q = 3329 ;
		localparam q2 = 6658;
		
		always_comb begin
		
		if (sum2>=q2)
			o_add1 = sum2 - q2;
		else if (sum2>=q && sum2 < q2)
			o_add1 = sum2 - q;
		else
			o_add1 = sum2;
		end
endmodule
