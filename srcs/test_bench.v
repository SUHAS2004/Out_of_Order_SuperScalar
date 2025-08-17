`timescale 1 ns / 1 ns

module main;
	//initializing the input and output data
  	reg clk;
	reg rst;
	reg stall;
	//instantiating the processor module 
	design_1_wrapper dut(clk,rst,stall);
  
	// Test clock generation - 10 ns Time period
	
	 always begin
	   #5 clk = !clk;
     end
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        stall = 1'b0;
        #35;
        rst = 1'b0; 
        #1000;
        $finish;
     end

endmodule 
