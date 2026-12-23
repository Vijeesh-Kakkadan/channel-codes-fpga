// Test bench for the (7,4) Hamming encoder: steps through all 16 messages.
module encoder_test;
reg clk;
reg [3:0] d;
wire [6:0] c;
hamen encoder_test(clk, d, c);
initial
begin
forever
begin
clk = 1;
#50 clk = 0;
#50 clk = 1;
end
end
initial
begin
d = 4'b0000;
#100 d = 4'b0001;
#100 d = 4'b0010;
#100 d = 4'b0011;
#100 d = 4'b0100;
#100 d = 4'b0101;
#100 d = 4'b0110;
#100 d = 4'b0111;
#100 d = 4'b1000;
#100 d = 4'b1001;
#100 d = 4'b1010;
#100 d = 4'b1011;
#100 d = 4'b1100;
#100 d = 4'b1101;
#100 d = 4'b1110;
#100 d = 4'b1111;
#100 $finish;
end
initial
begin
$monitor($time, " clk=%b, d=%b, c=%b", clk, d, c);
end
endmodule
