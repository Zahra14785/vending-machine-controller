module vending_machine(
    input  wire clk,
    input  wire reset,
    input  wire insert,
    input  wire [2:0] product,
    input  wire [1:0] coin,

    output reg  [4:0] balance_led,
    output reg  dispense_led,
    output reg  change_led
);

    localparam IDLE     = 3'b000;
    localparam SELECT   = 3'b001;
    localparam COLLECT  = 3'b010;
    localparam DISPENSE = 3'b011;
    localparam CHANGE   = 3'b100;

    parameter DISPENSE_TIME = 150_000_000;

    reg [2:0]  current_state, next_state;
    reg [4:0]  balance;
    reg [4:0]  price;
    reg [27:0] dispense_counter;
    reg [4:0]  effective_balance; 

    always @(*) begin
        case (product)
            3'd0: price = 5;
            3'd1: price = 10;
            3'd2: price = 15;
            3'd3: price = 20;
            3'd4: price = 25;
            default: price = 0;
        endcase
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state    <= IDLE;
            balance          <= 0;
            dispense_counter <= 0;
        end else begin
            current_state <= next_state;

            if (current_state == COLLECT && insert) begin
                case (coin)
                    2'b01: balance <= balance + 5;
                    2'b10: balance <= balance + 10;
                    2'b11: balance <= balance + 20;
                    default: balance <= balance;
                endcase
            end

            if (current_state == DISPENSE) begin
                if (dispense_counter < DISPENSE_TIME)
                    dispense_counter <= dispense_counter + 1;
            end else begin
                dispense_counter <= 0;
            end

            if (current_state == CHANGE || current_state == IDLE)
                balance <= 0;
        end
    end

    always @(*) begin
        next_state = current_state;

        case (current_state)

            IDLE:
                if (price != 0)
                    next_state = SELECT;
                else
                    next_state = IDLE;

            SELECT:
                next_state = COLLECT;

            COLLECT: begin
                effective_balance = balance;
                if (insert) begin
                    case (coin)
                        2'b01: effective_balance = balance + 5;
                        2'b10: effective_balance = balance + 10;
                        2'b11: effective_balance = balance + 20;
                        default: effective_balance = balance;
                    endcase
                end

                if (effective_balance >= price && price != 0)
                    next_state = DISPENSE;
                else
                    next_state = COLLECT;
            end

            DISPENSE:
                if (dispense_counter >= DISPENSE_TIME)
                    next_state = (balance > price) ? CHANGE : IDLE;
                else
                    next_state = DISPENSE;

            CHANGE:
                next_state = IDLE;

            default:
                next_state = IDLE;
        endcase
    end

    always @(*) begin
        balance_led  = balance;
        dispense_led = (current_state == DISPENSE);
        change_led   = (current_state == CHANGE);
    end

endmodule
