`timescale 1ns/1ps

module elevator_tb;

reg clk;
reg reset;
reg [1:0] target_floor;

wire [1:0] current_floor;
wire up;
wire down;
wire idle;

elevator_controller uut(
    .clk(clk),
    .reset(reset),
    .target_floor(target_floor),
    .current_floor(current_floor),
    .up(up),
    .down(down),
    .idle(idle)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    target_floor = 2'b00;

    #10 reset = 0;

    // Move to floor 3
    target_floor = 2'b11;

    #50;

    // Move to floor 1
    target_floor = 2'b01;

    #50;

    // Move to ground floor
    target_floor = 2'b00;

    #50;

    $finish;
end

endmodule