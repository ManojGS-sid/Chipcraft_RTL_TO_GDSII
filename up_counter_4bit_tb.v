module up_counter_4bit_tb;
  reg clk;
  reg reset;
  wire [3:0] count;
  
  up_counter_4bit uut (.clk(clk), .reset(reset), .count(count));
  
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("up_counter_4bit.vcd");
    $dumpvars();
    $monitor("time = %t | reset = %b | count = %b", $time , reset, count);
    
    clk = 0;
    reset = 1; #10;
    reset = 0; #200;
    
    $finish;
    
  end
endmodule