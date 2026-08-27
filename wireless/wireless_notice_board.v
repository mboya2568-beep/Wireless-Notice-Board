module wireless_notice_board (
    input        clk,
    input        reset,
    input        rx_valid,
    input  [7:0] rx_data,
    output reg [127:0] message
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        message <= 128'b0;
    end
    else if (rx_valid) begin
        // Shift previous message by 8 bits
        message <= {message[119:0], rx_data};
    end
end

endmodule