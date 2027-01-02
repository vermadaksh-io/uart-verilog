`timescale 1ns/1ns
module uart_rx_tb;
  reg clk = 0;
  reg rst = 1;
  reg start = 0;
  reg [7:0] tx_data = 0;
  reg [47:0] name = "GAURAV";
  wire tick, line, busy, valid;
  wire [7:0] rx_data;
  integer i;
  integer errors = 0;

  baud_gen #(.CLKS_PER_BIT(10)) baud (.clk(clk), .rst(rst), .tick(tick));
  uart_tx tx (.clk(clk), .rst(rst), .tick(tick), .start(start),
              .data(tx_data), .tx(line), .busy(busy));
  uart_rx #(.CLKS_PER_BIT(10)) rx (.clk(clk), .rst(rst), .rx(line),
                                   .data(rx_data), .valid(valid));

  always #10 clk = ~clk;

  initial begin
    $dumpfile("results/uart_rx.vcd");
    $dumpvars(0, uart_rx_tb);
    #40 rst = 0;

    for (i = 5; i >= 0; i = i - 1) begin
      tx_data = name[i*8 +: 8];
      #20 start = 1;
      #20 start = 0;
      @(posedge valid);
      #1;
      $display("Sent %c, received %c", tx_data, rx_data);
      if (rx_data != tx_data) errors = errors + 1;
      #400;
    end

    if (errors == 0) $display("PASS");
    else $display("FAIL");
    $finish;
  end

  initial begin
    #50000 $display("FAIL: nothing received");
    $finish;
  end
endmodule