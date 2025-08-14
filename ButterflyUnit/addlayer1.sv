module addlayer1 (
		input logic [11:0] u,t,
		output logic [12:0] sum
);
		always_comb begin 
			sum = u + t;
			end
endmodule

