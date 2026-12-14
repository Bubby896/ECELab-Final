module top 
(
    input clk,           // 100 MHz
    input btnC,          // reset
    input [15:0] sw,     // switches
    output [15:0] led,    //LEDs
    output [3:0] an,     //Outputs for 7-segment display
    output [6:0] seg     //Outputs for 7-segment display
);

/******** DO NOT MODIFY ********/
wire clk_1Hz;       //Generate Internal 1Hz Clock
wire btnC_1Hz;     //Stretch load signal

//If running simulation, output clock frequency is 100MHz, else 1Hz
`ifndef SYNTHESIS
    assign clk_1Hz = clk;
`else
    clk_div #(.INPUT_FREQ(100_000_000), .OUTPUT_FREQ(1)) clk_div_1Hz 
    (.iclk(clk) , .rst(btnC) , .oclk(clk_1Hz));
`endif

// Check stopwatch/timer frequency
initial begin
`ifndef SYNTHESIS
    $display("Stopwatch/Timer Frequency set to 100MHz");
`else
    $display("Stopwatch/Timer Frequency set to 1Hz");
`endif
end

//Seven Segment Display Interface
seven_segment_inf seven_segment_inf_inst (.clk(clk), .rst(btnC), .count(count) , .anode(an), .segs(seg));
/********************************/

/******** UNCOMMENT & UPDATE THIS SECTION ********/
// 6-bit wire carrying stopwatch or timer count to the seven-segment display
wire [5:0] count;

/******** UPDATE THIS SECTION ********/
/******* INITIALIZE STOPWATCH AND TIMER MODULE ***********/
// Control signals
wire mode   = sw[0];               // 0 = stopwatch, 1 = timer
wire run    = sw[1];               // 0 = pause, 1 = run
wire load   = sw[2];               // 1 = load value from load_value into timer
wire [5:0] load_value = sw[15:10]; // 6-bit value to load into timer

// Combine mode and run so only the selected counter runs
wire sw_en    = ~mode & run;
wire timer_en =  mode & run;

wire [5:0] stopOut;
wire [5:0] timerOut;

assign led[8:3]   = stopOut;
assign led[15:10] = timerOut;

// Stopwatch Module Instance (uses clk_1Hz)
stopwatch stpwtch(
    .clk(clk_1Hz),
    .rst(btnC),
    .en(sw_en),
    .state(stopOut)
);

// Timer Module Instance (uses clk_1Hz)
timer tim(
    .clk(clk_1Hz),
    .rst(btnC),
    .en(timer_en),
    .load(load),
    .load_value(load_value),
    .state(timerOut)
);

// Mux selecting stopwatch (0) or timer (1) for the 7-segment display
mux switch(
    .select(mode),
    .In0(stopOut),
    .In1(timerOut),
    .dout(count)
);

endmodule