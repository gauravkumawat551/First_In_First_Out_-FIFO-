`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module fifo_tb();
  reg clk, rst_n;
  reg wr_en_i, rd_en_i;
  reg [7:0] data_i;
  wire [7:0] data_o;
  wire full_o, empty_o;
  integer i;

  // Instantiate FIFO Module
  syn_fifo syn_fifo1 (
    .clk(clk),
    .rst_n(rst_n),
    .wr_en_i(wr_en_i),
    .data_i(data_i),
    .full_o(full_o),
    .rd_en_i(rd_en_i),
    .data_o(data_o),
    .empty_o(empty_o)
  );

  // Clock Generation
  initial clk = 1'b1;
  always #50 clk = ~clk;  // 100ns clock period (50ns high, 50ns low)

  // Testbench Sequence
  initial begin
    rst_n = 1'b1;
    wr_en_i = 1'b0;
    rd_en_i = 1'b0;
    data_i = 8'b0;

    #100 rst_n = 1'b0;  // Assert reset
    #100 rst_n = 1'b1;  // Deassert reset

    // Write 8 values into FIFO
    wr_en_i = 1'b1;
    for (i = 0; i < 8; i = i + 1) begin
      data_i = i;
      #100;
    end
    wr_en_i = 1'b0;  // Stop writing

    // Read 8 values from FIFO
    rd_en_i = 1'b1;
    for (i = 0; i < 8; i = i + 1) begin
      #100;
    end
    rd_en_i = 1'b0;  // Stop reading

    // Write again
    wr_en_i = 1'b1;
    for (i = 0; i < 8; i = i + 1) begin
      data_i = i + 8;  // New data values
      #100;
    end
    wr_en_i = 1'b0;

    #100;
    $stop;
  end

endmodule

