// Stopwatch: Modulo-60 up-counter (0 to 59) with enable and asynchronous reset
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     // 6-bits to represent the highest number 59
);

wire check;
wire carry1, carry2, carry3, carry4, carry5;
wire sum0, sum1, sum2, sum3, sum4, sum5;
wire w0, w1, w2, w3, w4, w5;

// 6-bit ripple-carry adder: adds en (1 = count up, 0 = hold current state)
full_adder adder0(
    .A(state[0]),
    .B(en),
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
    .C_out(carry3)
);

full_adder adder3(
    .A(state[3]),
    .B(1'b0),
    .C_in(carry3),
    .Y(sum3),
    .C_out(carry4)
);

full_adder adder4(
    .A(state[4]),
    .B(1'b0),
    .C_in(carry4),
    .Y(sum4),
    .C_out(carry5)
);

full_adder adder5(
    .A(state[5]),
    .B(1'b0),
    .C_in(carry5),
    .Y(sum5),
    .C_out()
);

// Detect state == 59 (6'b111011) only while running so pausing at 59 holds 59
assign check = en & state[0] & state[1] & ~state[2] & state[3] & state[4] & state[5];

// Reset next state to 0 when wrapping from 59 to 0
assign w0 = sum0 & ~check;
assign w1 = sum1 & ~check;
assign w2 = sum2 & ~check;
assign w3 = sum3 & ~check;
assign w4 = sum4 & ~check;
assign w5 = sum5 & ~check;

// 6 D-flip-flops with asynchronous reset
dff d0(
    .Q(state[0]),
    .d(w0),
    .reset(rst),
    .clk(clk)
);

dff d1(
    .Q(state[1]),
    .d(w1),
    .reset(rst),
    .clk(clk)
);

dff d2(
    .Q(state[2]),
    .d(w2),
    .reset(rst),
    .clk(clk)
);

dff d3(
    .Q(state[3]),
    .d(w3),
    .reset(rst),
    .clk(clk)
);

dff d4(
    .Q(state[4]),
    .d(w4),
    .reset(rst),
    .clk(clk)
);

dff d5(
    .Q(state[5]),
    .d(w5),
    .reset(rst),
    .clk(clk)
);

endmodule