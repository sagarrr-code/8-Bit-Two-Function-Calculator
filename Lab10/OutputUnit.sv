module OutputUnit (
    input [7:0] A,
    output [0:6] HEX0,
    output [0:6] HEX1,
    output [0:6] HEX2,
    output HEX_g
);

    logic [7:0] B_Out;
    logic [3:0] Output_Ones; 
	 logic[3:0] Output_Tens;
    logic [1:0] Output_Hundreds;

assign HEX_g = ~A[7];
twoSIGN twoSIGN_inst
(
	.A(A) ,	// input [(N-1):0] A_sig
	.B(B_Out) 	// output [(N-1):0] B_sig
);

binary2bcd binary2bcd_inst
(
	.A(B_Out) ,	// input [7:0] A_sig
	.ONES(Output_Ones) ,	// output [3:0] ONES_sig
	.TENS(Output_Tens) ,	// output [3:0] TENS_sig
	.HUNDREDS(Output_Hundreds) 	// output [1:0] HUNDREDS_sig
);

bcd2seven bcd2seven_inst0
(
	.BIN(Output_Ones) ,	// input  BIN_sig
	.SEG(HEX0) 	// output  SEG_sig
);
bcd2seven bcd2seven_inst1
(
	.BIN(Output_Tens) ,	// input  BIN_sig
	.SEG(HEX1) 	// output  SEG_sig
);
bcd2seven bcd2seven_inst2
(
	.BIN(Output_Hundreds) ,	// input  BIN_sig
	.SEG(HEX2) 	// output  SEG_sig
);
endmodule