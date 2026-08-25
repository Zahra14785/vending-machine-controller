`timescale 1ns/1ps

module tb_vending_machine;

    reg clk;
    reg reset;
    reg insert;
    reg [2:0] product;
    reg [1:0] coin;

    wire [4:0] balance_led;
    wire dispense_led;
    wire change_led;

    vending_machine dut (
        .clk(clk),
        .reset(reset),
        .insert(insert),
        .product(product),
        .coin(coin),
        .balance_led(balance_led),
        .dispense_led(dispense_led),
        .change_led(change_led)
    );

    defparam dut.DISPENSE_TIME = 10;

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        insert = 0;
        product = 0;
        coin = 0;

        #20;
        reset = 0;

        product = 3;          
        #20;

        insert = 1; coin = 2'b10; 
        #10 insert = 0;
        #50;

        insert = 1; coin = 2'b10;
        #10 insert = 0;

        #200;

        product = 1;          
        #20;

        insert = 1; coin = 2'b11;
        #10 insert = 0;

        #200;

        product = 4;          
        #20;

        insert = 1; coin = 2'b01; 
        #10 insert = 0;
        #100;

        $stop;
    end

endmodule
