// Timer: 6-bit down-counter with synchronous load, hold-at-zero, and asynchronous reset
module timer(
    input clk,
    input rst,
    input en,               // 1 = count down, 0 = pause
    input load,             // 1 = load load_value into counter on next clock edge
    input [5:0] load_value, // 6-bit value to load into counter
    output [5:0] state      // 6-bit current timer value
);

wire w0, w1, w2, w3, w4, w5;
wire is_zero;
wire count_en;
wire [5:0] muxOut;
wire [5:0] nextState;

// Down-counter next-state logic (current state - 1)
assign w0 = ~state[0];
assign w1 = state[1] ^ ~state[0];
assign w2 = state[2] ^ (~state[1] & ~state[0]);
assign w3 = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
assign w4 = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
assign w5 = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

// Stop decrementing once timer reaches 0 (prevents wrapping to 63)
assign is_zero  = ~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4] & ~state[5];
assign count_en = en & ~is_zero;

// First mux: hold current state (0) or decrement (1)
mux muxEn(
    .select(count_en),
    .In0(state),
    .In1({w5, w4, w3, w2, w1, w0}),
    .dout(muxOut)
);

// Second mux: load overrides enable/pause
mux muxLoad(
    .select(load),
    .In0(muxOut),
    .In1(load_value),
    .dout(nextState)
);

// 6 D-flip-flops with asynchronous reset
dff d0(
    .Q(state[0]),
    .d(nextState[0]),
    .reset(rst),
    .clk(clk)
);

dff d1(
    .Q(state[1]),
    .d(nextState[1]),
    .reset(rst),
    .clk(clk)
);

dff d2(
    .Q(state[2]),
    .d(nextState[2]),
    .reset(rst),
    .clk(clk)
);

dff d3(
    .Q(state[3]),
    .d(nextState[3]),
    .reset(rst),
    .clk(clk)
);

dff d4(
    .Q(state[4]),
    .d(nextState[4]),
    .reset(rst),
    .clk(clk)
);

dff d5(
    .Q(state[5]),
    .d(nextState[5]),
    .reset(rst),
    .clk(clk)
);

endmodule