`timescale 1ns/1ps

module wireless_notice_board_tb;

reg clk;
reg reset;
reg rx_valid;
reg [7:0] rx_data;

wire [127:0] message;

wireless_notice_board uut (
    .clk(clk),
    .reset(reset),
    .rx_valid(rx_valid),
    .rx_data(rx_data),
    .message(message)
);

always #5 clk = ~clk;

task send_char;
    input [7:0] data;
    begin
        @(negedge clk);
        rx_data = data;
        rx_valid = 1'b1;

        @(negedge clk);
        rx_valid = 1'b0;
    end
endtask

initial begin
    clk = 0;
    reset = 1;
    rx_valid = 0;
    rx_data = 0;

    #10;
    reset = 0;

    // Send "HELLO"
    send_char("H");
    send_char("E");
    send_char("L");
    send_char("L");
    send_char("O");

    #20;

    $display("Notice Board Message = %s", message);

    #20;
    $finish;
end

endmodule