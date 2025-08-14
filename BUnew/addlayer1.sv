module addlayer1 (
		input logic [11:0] u,t,w,a,
		output logic [12:0] sum,t_sub,
		output logic [11:0] wgs
);
		always_comb begin 
			sum = u + t;
			wgs = w;
			t_sub = a;
			end
endmodule

