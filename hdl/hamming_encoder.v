// (7,4) Hamming encoder
// BTech final year project, Vidya Academy of Science and Technology, 2018
// Parity: c0 = d0^d2^d3, c1 = d0^d1^d2, c2 = d1^d2^d3. Message bits follow (systematic code).
module hamen(clk, d, c);
input clk;
input [0:3] d;
output reg [0:6] c;
always @(posedge clk)
begin
c[0] = d[0]^d[2]^d[3];
c[1] = d[0]^d[1]^d[2];
c[2] = d[1]^d[2]^d[3];
c[3] = d[0];
c[4] = d[1];
c[5] = d[2];
c[6] = d[3];
end
endmodule
