`timescale 1ns/1ns
module baud_gen_tb;
reg clk = 0;
reg rst = 1;
wire tick;


baud_gen #(.CLKS_PER_BIT(10)) dut (.clk(clk), .rst(rst), .tick(tick));
always #10 clk = ~clk;
always @(posedge tick) $display("Tick at %0t ns", $time);

initial begin
$dumpfile("results/baud_gen.vcd");
$dumpvars(0, baud_gen_tb);
#40 rst = 0;
#1000 $finish;
end
endmodule
