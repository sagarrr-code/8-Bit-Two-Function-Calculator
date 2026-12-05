
module TestCU(
    input CLOCK_50,
    input [1:0] KEY,
    input [3:0] row,
    output [3:0] col,
    output [5:0] LEDR,
    output [4:0] LEDG
);

logic [3:0] value;
logic trig;
logic [15:0] BCD;

logic Reset, LoadA, LoadB, AddSub, LoadR, IUAU;

keypad_input #(.DIGITS(4)) keypad_input_inst
(
    .clk(CLOCK_50),
    .reset(KEY[1]),
    .row(row),
    .col(col),
    .out(BCD),
    .value(value),
    .trig(trig)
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

assign LEDR[0] = Reset;
assign LEDR[1] = LoadA;
assign LEDR[2] = LoadB;
assign LEDR[3] = AddSub;
assign LEDR[4] = LoadR;
assign LEDR[5] = IUAU;

assign LEDG[4] = trig;
assign LEDG[3:0] = value;

endmodule
