module elevator_controller(
    input clk,
    input reset,
    input [1:0] target_floor,
    output reg [1:0] current_floor,
    output reg up,
    output reg down,
    output reg idle
);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        current_floor <= 2'b00;
        up <= 0;
        down <= 0;
        idle <= 1;
    end
    else
    begin
        if(current_floor < target_floor)
        begin
            current_floor <= current_floor + 1;
            up <= 1;
            down <= 0;
            idle <= 0;
        end
        else if(current_floor > target_floor)
        begin
            current_floor <= current_floor - 1;
            up <= 0;
            down <= 1;
            idle <= 0;
        end
        else
        begin
            up <= 0;
            down <= 0;
            idle <= 1;
        end
    end
end

endmodule