`timescale 1ns/1ps

module halfadder_gatelevel_tb;
  reg a;
  reg b;
  wire sum;
  wire carry;
  
  halfadder_gatelevel uut(.a(a), .b(b), .sum(sum), .carry(carry));
  
  initial begin 
    $dumpfile ("halfadder_gatelevel.vcd");
    $dumpvars (0,halfadder_gatelevel_tb);
    
    a = 0; b = 0; #10 $display ("%b %b | %b %b", a,b,sum,carry);
    a = 0; b = 1; #10 $display ("%b %b | %b %b", a,b,sum,carry);
    a = 1; b = 0; #10 $display ("%b %b | %b %b", a,b,sum,carry);
    a = 1; b = 1; #10 $display ("%b %b | %b %b", a,b,sum,carry);
    
    $finish;
  end
endmodule
