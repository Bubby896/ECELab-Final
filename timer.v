//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input reset,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] stateOut     //6-bits to represent the highest number 59
);

wire [5:0] muxOut;
wire [5:0] nextState = {w5, w4, w3, w2, w1, w0};
wire [5:0] state;
assign stateOut = state;

dff d0(
.Q(state[0]),
.d(nextState[0]),
.reset(reset),
.clk(clk)
);

dff d1(
.Q(state[1]),
.d(nextState[1]),
.reset(reset),
.clk(clk)
);

dff d2(
.Q(state[2]),
.d(nextState[2]),
.reset(reset),
.clk(clk)
);

dff d3(
.Q(state[3]),
.d(nextState[3]),
.reset(reset),
.clk(clk)
);

dff d4(
.Q(state[4]),
.d(nextState[4]),
.reset(reset),
.clk(clk)
);

dff d5(
.Q(state[5]),
.d(nextState[5]),
.reset(reset),
.clk(clk)
);



assign w0 = ~state[0] ;   
assign w1 = state[1] ^ ~state[0] ;   
assign w2 = state[2] ^ (~state[1] & ~state[0]);
assign w3 = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
assign w4 = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
assign w5 = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

mux muxEn (

    .select(en),
    .In0(state),
    .In1({w5, w4, w3, w2, w1, w0}),
    .dout(muxOut)
 );
 
 mux muxLoad (

    .select(load),
    .In0(muxOut),
    .In1(load_value),
    .dout(nextState)
 );
endmodule