module timer_tb();
  reg clk;
  reg [7:0] load_value;
  reg load_signal;
  wire [1:0] state;
  wire done;

  // Steps thru one HIGH->LOW clock cycle
  task step;
    begin
      clk = 1;
      #1;
      clk = 0;
      #1;
    end
  endtask

  timer DUT(
    .clk,
    .load_value,
    .load_signal,
    .state,
    .done
  );

  // Could also use this method, but less control over stimulus
  // always begin
  //   #0.5 clk = ~clk;
  // end

  integer i;
  initial begin
    $dumpfile("1_basic_timer.vcd");
    $dumpvars(0, timer_tb);

    // Initial conditions
    clk = 0;
    load_value  = 7'd0;
    load_signal = 0;
    step();

    // Set timer initial value
    load_value  = 7'd3;
    step();

    // Load in the initial value
    load_signal = 1;
    step();

    // Begin counting down to 0
    repeat (load_value)
      step();

    $display("Done? %d", done);

    // Extra step just for demonstration
    step();

    $finish;
  end

endmodule // timer_tb
