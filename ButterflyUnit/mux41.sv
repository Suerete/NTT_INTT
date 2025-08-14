module mux41 (
		input logic [11:0] a,b,c,d,
		input logic [1:0] sel,
		output logic [11:0] o
);
		always_comb begin 
			case (sel)
				2'b00: o = a;
				2'b01: o = b;
				2'b10: o = c;
				2'b11: o = d;
				default: o = 12'b0;
			endcase
		end
			
endmodule
