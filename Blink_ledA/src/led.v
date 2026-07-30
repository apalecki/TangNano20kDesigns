module led(
    input Clock,
    output IO_voltage
);

// TangNano20k runs at 27MHz so to blink every
// .5s we need to count 13,499,499 rising edges
parameter count_value = 13_499_999;

reg [23:0]  count_value_reg; // for storing current count
reg         count_value_flag; // for storing IO change flag

always @(posedge Clock) begin
    if ( count_value_reg <= count_value ) begin // if count isn't at .5s
        count_value_reg <= count_value_reg + 1'b1; // add count
        count_value_flag <= 1'b0; // keep flag down
    end
    else begin // count is at .5s
        count_value_reg <= 23'b0; // clear counter
        count_value_flag <= 1'b1; // raise flag
    end
end

reg IO_voltage_reg = 1'b0; // led initial state

always @(posedge Clock) begin
    if ( count_value_flag ) // raised flag
        IO_voltage_reg <= ~IO_voltage_reg; // flips state of led
    else
        IO_voltage_reg <= IO_voltage_reg; // no state change if flag down
end

// connects the port with the reg value
assign IO_voltage = IO_voltage_reg;

endmodule