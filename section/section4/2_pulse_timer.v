module pulse_timer(
  input clk,
  input [7:0] load_value,
  input load_signal,
  output done
);

  // 1. Define states
  `define STATE_INITIAL 2'd0
  `define STATE_COUNTING 2'd1
  `define STATE_DONE 2'd2

  // 2. Create DFFs for stateful values
  //    - Need to keep track of 2 values:
  //      1. Current state
  //      2. Value to count down with
  reg [1:0] next_state;
  wire [1:0] state;
  dff #(.WIDTH(2)) state_reg(
    .clk,
    .d(next_state),
    .q(state)
  );

  reg [7:0] next_value;
  wire [7:0] value;
  dff #(.WIDTH(8)) value_reg(
    .clk,
    .d(next_value),
    .q(value)
  );

  // 3. Implement state machine with pure combinational logic in `always` block
  //    - Please use ONLY case/casex statements!
  //    - We do not want to infer a latch
  always @(*) begin
    case (state)
      `STATE_INITIAL: begin
        next_state = (load_signal) ? ((load_value == 8'd0) ? `STATE_DONE : `STATE_COUNTING)
                                  : `STATE_INITIAL;
        next_value = (load_signal) ? load_value : 8'd0;
      end
      `STATE_COUNTING: begin
        next_state = (value == 8'd1) ? `STATE_DONE : `STATE_COUNTING;
        next_value = value - 8'd1;
      end
      `STATE_DONE: begin
        // Simple change, just return to initial state
        next_state = `STATE_INITIAL;
        next_value = 8'd0;
      end
      default: begin
        next_state = `STATE_INITIAL;
        next_value = 8'd0;
      end
    endcase
  end

  // 4. (Optional) Extra combinational logic (i.e. `assign`)
  assign done = (state == `STATE_DONE);
  // assign done = (value == 8'd0);

endmodule
