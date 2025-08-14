module div2layer2 (
		input logic [11:0] x3,
		input logic [11:0] xdiv22,
		output logic [11:0] y2 
);
		logic b;
		localparam c = 1665;
		localparam q = 3329;
		logic [12:0] sum;
		logic [11:0] yn;
		
		assign b = x3[0];
		
		always_comb begin
			sum = xdiv22 + c;
				if (sum >= q)
					yn = sum - q;
				else 
					yn = sum;
			end
		always_comb begin
			if (!b)
				y2 <= xdiv22;
			else
				y2 <= yn;
				end
endmodule
