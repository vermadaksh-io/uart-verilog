module uart_rx #(parameter CLKS_PER_BIT = 5208) (
  input  clk,
  input  rst,
  input  rx,
  output reg [7:0] data,
  output reg valid
);
  localparam IDLE = 0, START = 1, DATA = 2, STOP = 3;

  reg [1:0]  state;
  reg [15:0] count;
  reg [2:0]  index;
  reg rx1, rx2;

  always @(posedge clk) begin
    if (rst) begin
      state <= IDLE;
      count <= 0;
      index <= 0;
      data  <= 0;
      valid <= 0;
      rx1   <= 1;
      rx2   <= 1;
    end else begin
      rx1   <= rx;
      rx2   <= rx1;
      valid <= 0;
      count <= count + 1;

      case (state)
        IDLE: begin
          count <= 0;
          if (rx2 == 0) state <= START;
        end

        START: if (count == CLKS_PER_BIT/2 - 1) begin
          count <= 0;
          index <= 0;
          if (rx2 == 0) state <= DATA;
          else          state <= IDLE;
        end

        DATA: if (count == CLKS_PER_BIT - 1) begin
          count       <= 0;
          data[index] <= rx2;
          index       <= index + 1;
          if (index == 7) state <= STOP;
        end

        STOP: if (count == CLKS_PER_BIT - 1) begin
          valid <= rx2;
          state <= IDLE;
        end
      endcase
    end
  end
endmodule