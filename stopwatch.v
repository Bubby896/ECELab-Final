//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input reset,
    input en,
    output [5:0] state,     //6-bits to represent the highest number 59
    output counter
);

wire check;
wire carry1, carry2, carry3, carry4, carry5;
wire sum0, sum1, sum2, sum3, sum4, sum5;
wire w0, w1, w2, w3, w4, w5;
wire finalCheck;

full_adder adder0(
.A(state[0]),
.B(1'b1),
.C_in(1'b0),
.Y(sum0),
.C_out(carry1)
);

full_adder adder1(
.A(state[1]),
.B(1'b0),
.C_in(carry1),
.Y(sum1),
.C_out(carry2)
);

full_adder adder2(
.A(state[2]),
.B(1'b0),
.C_in(carry2),
.Y(sum2),
.C_out()
);

full_adder adder3(
.A(state[1]),
.B(1'b0),
.C_in(carry2),
.Y(sum3),
.C_out(carry3)
);

full_adder adder4(
.A(state[2]),
.B(1'b0),
.C_in(carry3),
.Y(sum4),
.C_out(carry4)
);

full_adder adder5(
.A(state[1]),
.B(1'b0),
.C_in(carry4),
.Y(sum5),
.C_out(carry5)
);

    
assign check = state[0] & state[1] & ~state[2] & state[3] & state[4] & state[5];
// bitwise logic for reset
assign w0 = sum0 & ~check;
assign w1 = sum1 & ~check;
assign w2 = sum2 & ~check;
assign w3 = sum3 & ~check;
assign w4 = sum4 & ~check;
assign w5 = sum5 & ~check;
   
dff d0(
.Q(state[0]),
.d(w0),
.en(enable),
.reset(reset),
.clk(clk)
);

dff d1(
.Q(state[1]),
.d(w1),
.en(enable),
.reset(reset),
.clk(clk)
);

dff d2(
.Q(state[2]),
.d(w2),
.en(enable),
.reset(reset),
.clk(clk)
);

dff d3(
.Q(state[3]),
.d(w3),
.en(enable),
.reset(reset),
.clk(clk)
);

dff d4(
.Q(state[4]),
.d(w4),
.en(enable),
.reset(reset),
.clk(clk)
);

dff d5(
.Q(state[5]),
.d(w5),
.en(enable),
.reset(reset),
.clk(clk)
);

assign finalCheck = check ^ counter;

dff d6(
.Q(counter),
.d(finalCheck),
.reset(reset),
.en(enable),
.clk(clk)
);

endmodule




