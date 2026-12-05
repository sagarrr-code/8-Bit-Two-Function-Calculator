module Control_Unit(
    input clock, clear_all, trig,
    input [3:0] value,
    output logic Reset, LoadA, LoadB, AddSub, LoadR, IUAU
);

logic [2:0] state, nextstate;

parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010,
          S3 = 3'b011, S4 = 3'b100;

parameter keyA = 4'd10, keyB = 4'd11, keyE = 4'd15;

always_ff @(posedge clock, negedge clear_all)
	if (clear_all == 0) begin
     state <= S0;
	  AddSub <= 0;
	  end
        else begin
            state <= nextstate;

 if (state == S1 && trig) begin
    if (value == 10)
        AddSub <= 0;
    else if (value == 11)
        AddSub <= 1;
end
end
always @ (state, trig, value)
begin

     nextstate = state;

     Reset = 1;
     LoadA = 1;
     LoadB = 1;
     LoadR = 1;
     IUAU = 0;
		  
case (state)
   S0: begin
       Reset = 0;

       if (trig && value != keyA && value != keyB && value != keyE) 
    nextstate = S1;
       end

S1: begin
      LoadA = 0;

      if (trig && (value == keyA || value == keyB))
      nextstate = S2;
      end

S2: begin
    if (trig && value != keyE && value != keyA && value != keyB)  
    nextstate = S3;
    end

S3: begin
	LoadB = 0;

	if (trig && value == keyE)
	nextstate = S4;
	end

S4: begin
    LoadR = 0;
    IUAU = 1;
    end

    default: begin
    nextstate = S0;
    Reset = 0;
    end

      endcase
   end
endmodule