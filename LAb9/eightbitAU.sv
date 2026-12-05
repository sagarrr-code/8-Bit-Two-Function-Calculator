module eightbitAU (
input [7:0] X, //declare data input
input InA, InB, Out, Clear, Add_Subtract, //declare control inputs
output logic [7:0] Rout, //declare result output
output logic [3:0] Ccout, //declare condition code output
output logic [0:6] Hex1, Hex0); //declare seven-segment outputs
//Declare internal nodes
logic [7:0] Aout, Bout, R; //declare register outputs
logic Cout, OV, ZERO, NEG; //declare condition codes

assign NEG = R[7];
assign ZERO = ~(R[7] | R[6] | R[5] | R[4] | R[3] | R[2] | R[1] | R[0]);
//Make internal node assignments

//Instantiate registers
NBit_Register #(4'd8)  regA
(
	.D(X) ,	// input [(N-1):0] D_sig
	.CLK(InA) ,	// input  CLK_sig
	.CLR(Clear) ,	// input  CLR_sig
	.Q(Aout) 	// output [(N-1):0] Q_sig
);

NBit_Register #(4'd8)  regB
(
	.D(X) ,	// input [(N-1):0] D_sig
	.CLK(InB) ,	// input  CLK_sig
	.CLR(Clear) ,	// input  CLR_sig
	.Q(Bout) 	// output [(N-1):0] Q_sig
);

NBit_Register #(4'd4) regCC
(
	.D({Cout, OV, ZERO, NEG}) ,	// input [(N-1):0] D_sig
	.CLK(Out) ,	// input  CLK_sig
	.CLR(Clear) ,	// input  CLR_sig
	.Q(Ccout) 	// output [(N-1):0] Q_sig
);

NBit_Register #(4'd8) regR
(
	.D(R) ,	// input [(N-1):0] D_sig
	.CLK(Out) ,	// input  CLK_sig
	.CLR(Clear) ,	// input  CLR_sig
	.Q(Rout) 	// output [(N-1):0] Q_sig
);

//Instantiate full adders
ripplecarryaddsub ripplecarryaddsub_inst
(
	.A(Aout) ,	// input [7:0] A_sig
	.B(Bout) ,	// input [7:0] B_sig
	.Add_subtract(Add_Subtract) ,	// input  Add_subtract_sig
	.S(R) ,	// output [7:0] S_sig
	.Cout(Cout) ,	// output  Cout_sig
	.OVR(OV) 	// output  OVR_sig
);

//Instantiate bin2sev decoders
binary2seven binary2seven_inst_low
(
	.w(Rout[3]) ,	// input  w_sig
	.x(Rout[2]) ,	// input  x_sig
	.y(Rout[1]) ,	// input  y_sig
	.z(Rout[0]) ,	// input  z_sig
	.a(Hex1[0]) ,	// output  a_sig
	.b(Hex1[1]) ,	// output  b_sig
	.c(Hex1[2]) ,	// output  c_sig
	.d(Hex1[3]) ,	// output  d_sig
	.e(Hex1[4]) ,	// output  e_sig
	.f(Hex1[5]) ,	// output  f_sig
	.g(Hex1[6]) 	// output  g_sig
);
binary2seven binary2seven_inst_high
(
	.w(Rout[7]) ,	// input  w_sig
	.x(Rout[6]) ,	// input  x_sig
	.y(Rout[5]) ,	// input  y_sig
	.z(Rout[4]) ,	// input  z_sig
	.a(Hex0[0]) ,	// output  a_sig
	.b(Hex0[1]) ,	// output  b_sig
	.c(Hex0[2]) ,	// output  c_sig
	.d(Hex0[3]) ,	// output  d_sig
	.e(Hex0[4]) ,	// output  e_sig
	.f(Hex0[5]) ,	// output  f_sig
	.g(Hex0[6]) 	// output  g_sig
);

endmodule