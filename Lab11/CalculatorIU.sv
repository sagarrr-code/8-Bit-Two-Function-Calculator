module CalculatorIU (
    input CLOCK_50,
    input reset,
    input [3:0] row,
    output [3:0] col,
    output [7:0] LEDR,
    output trig,          
    output [3:0] value     
);

    logic [15:0] BCD;

    logic [7:0] binarySM;
	 
    keypad_input #(
        .DIGITS(4)
    ) keypad_input_inst (
        .clk(CLOCK_50),
        .reset(reset),
        .row(row),
        .col(col),
        .out(BCD),
        .value(value),
        .trig(trig)
    );

    BCD2BinarySM #(
        .N(8)
    ) BCD2BinarySM_inst (
        .BCD(BCD),
        .binarySM(binarySM)
    );

    BinarySM_to_2scomp BinarySM_to_2scomp_inst
(
	.A(binarySM) ,	
	.B(LEDR) 	
);
endmodule