`timescale 1ns/1ns
module uart_tx_tb;
  reg clk = 0;
  reg rst = 1;
  reg start = 0;
  reg [7:0] data = 8'h41;
  reg [9:0] frame;
  wire tick, tx, busy;
  integer i;

  baud_gen #(.CLKS_PER_BIT(10)) baud (.clk(clk), .rst(rst), .tick(tick));
  uart_tx dut (.clk(clk), .rst(rst), .tick(tick), .start(start),
               .data(data), .tx(tx), .busy(busy));

  always #10 clk = ~clk;

  initial begin
    $dumpfile("results/uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);
    #40 rst = 0;
    #20 start = 1;
    #20 start = 0;

    @(negedge tx);
    #100;
    for (i = 0; i < 10; i = i + 1) begin
      frame[i] = tx;
      $display("Bit %0d = %b", i, tx);
      #200;
    end

    if (frame == {1'b1, data, 1'b0}) $display("PASS");
    else $display("FAIL");
    $finish;
  end
endmodule