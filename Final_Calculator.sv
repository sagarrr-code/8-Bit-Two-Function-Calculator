module Final_Calculator (
    input CLOCK_50,
    input [1:0] KEY,
    input [3:0] row,
    output [3:0] col,
    output [0:6] HEX0, HEX1, HEX2, HEX3,
    output logic [9:0] LEDR
);

logic [7:0] X, Rout, TC;
logic [3:0] value, Ccout;
logic trig;

logic Reset, LoadA, LoadB, AddSub, LoadR, IUAU;

logic [0:6] AU_Hex0, AU_Hex1;
logic HEX_g;
logic Out;
logic LoadA_prev;
logic ClearEntry;
logic IU_Reset;

always_ff @(posedge CLOCK_50 or negedge KEY[0])
begin
    if (!KEY[0])
        Out <= 0;
    else
        Out <= ~LoadR;
end
always_ff @(posedge CLOCK_50 or negedge KEY[0])
begin
    if (!KEY[0])
    begin
        LoadA_prev <= 1;
        ClearEntry <= 0;
    end
    else
    begin
        LoadA_prev <= LoadA;
        ClearEntry <= LoadA & ~LoadA_prev;
    end
end

assign IU_Reset = KEY[0] & KEY[1] & ~ClearEntry;

CalculatorIU CalculatorIU_inst
(
	.CLOCK_50(CLOCK_50) ,	// input  CLOCK_50_sig
	.reset(IU_Reset) ,	// input  reset_sig
	.row(row) ,	// input [3:0] row_sig
	.col(col) ,	// output [3:0] col_sig
	.LEDR(X) ,	// output [7:0] LEDR_sig
	.trig(trig) ,	// output  trig_sig
	.value(value) 	// output [3:0] value_sig
);


Control_Unit Control_Unit_inst
(
    .clock(CLOCK_50),
    .clear_all(KEY[0]),
    .trig(trig),
    .value(value),
    .Reset(Reset),
    .LoadA(LoadA),
    .LoadB(LoadB),
    .AddSub(AddSub),
    .LoadR(LoadR),
    .IUAU(IUAU)
);


eightbitAU eightbitAU_inst
(
	.X(X) ,	// input [7:0] X_sig
	.InA(LoadA) ,	// input  InA_sig
	.InB(LoadB) ,	// input  InB_sig
	.Out(Out) ,	// input  Out_sig
	.Clear(Reset) ,	// input  Clear_sig
	.Add_Subtract(AddSub) ,	// input  Add_Subtract_sig
	.Rout(Rout) ,	// output [7:0] Rout_sig
	.Ccout(Ccout) ,	// output [3:0] Ccout_sig
	.Hex1(AU_Hex1) ,	// output [0:6] Hex1_sig
	.Hex0(AU_Hex0) 	// output [0:6] Hex0_sig
);

assign TC = (IUAU) ? Rout : X;
OutputUnit OutputUnit_inst
(
	.A(TC) ,	// input [7:0] A_sig
	.HEX0(HEX0) ,	// output [6:0] HEX0_sig
	.HEX1(HEX1) ,	// output [6:0] HEX1_sig
	.HEX2(HEX2) ,	// output [6:0] HEX2_sig
	.HEX_g(HEX_g) 	// output  HEX_g_sig
);
assign HEX3 = {6'b111111, HEX_g};
assign LEDR[7:0] = TC; 
assign LEDR[8] = Ccout[1];
assign LEDR[9] = Ccout[2];
endmodule