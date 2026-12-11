module mux(
    input select,
    input [5:0] In0, In1,
    output [5:0] dout
    );
    
    assign dout = (select ? In1 : In0);
    
                    
                
endmodule