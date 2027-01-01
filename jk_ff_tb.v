module jk_ff_tb;
  reg preset;
  reg clk;
  reg j;
  reg k;
  wire q;
  wire qn;
  
  jk_ff dut (
    .preset(preset), .clk(clk), .j(j), .k(k), .q(q), .qn(qn));
  
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile ("jk_ff.vcd");
    $dumpvars (0,jk_ff_tb);
    $monitor ("%0t |preset = %b j = %b k = %b | q = %b Qn = %b", $time,preset,j,k,q,qn);
    
    clk = 0;
    preset = 1;
    j = 0;
    k = 0;
    
    #7;
    preset = 0;
    #10 j = 0; k = 0;
    #10 j = 0; k = 1;
    #10 j = 1; k = 0;
    #10 j = 1; k = 1;
    #10 j = 1; k = 1;
    
    #3 preset = 1;
    #4 preset = 0;
    #20 $finish;
  end
endmodule