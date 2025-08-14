module TinhToan2 (
			input logic [11:0] CL5,
			input logic [11:0] CH5,
			output logic [15:0] C5
);
		logic a;
		logic [11:0] CH51;
		assign a = CH5[11];
		assign CH51 = (~CH5);
		always_comb begin
			if (a)
			C5 <= (CL5 << 3) + CH51 + 1 + ((CL5 << 2) + CL5);
			else
			C5 <= (CL5 << 3) - CH5 + ((CL5 << 2) + CL5);
			end
		
endmodule
