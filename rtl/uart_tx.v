module uart_tx (
  input  clk,
  input  rst,
  input  tick,
  input  start,
  input  [7:0] data,
  output reg tx,
  output reg busy
);
  localparam IDLE = 0, START = 1, DATA = 2, STOP = 3;

  reg [1:0] state;
  reg [7:0] shift;
  reg [2:0] index;

  always @(posedge clk) begin
    if (rst) begin
      state <= IDLE;
      tx    <= 1;
      busy  <= 0;
      shift <= 0;
      index <= 0;
    end else begin
      case (state)
        IDLE: if (start) begin
          shift <= data;
          busy  <= 1;
          state <= START;
        end

        START: if (tick) begin
          tx    <= 0;
          index <= 0;
          state <= DATA;
        end

        DATA: if (tick) begin
          tx    <= shift[index];
          index <= index + 1;
          if (index == 7) state <= STOP;
        end

        STOP: if (tick) begin
          tx    <= 1;
          busy  <= 0;
          state <= IDLE;
        end
      endcase
    end
  end
endmodule