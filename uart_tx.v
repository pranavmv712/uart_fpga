module uart_tx( input clk,
                input reset,
                input tx_tick,
                input [7:0] data_in,
                input tx_start,
                //input rx,
                output tx,
                output tx_ready);


    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam DATA_T = 2'b10;
    localparam STOP = 2'b11;

    reg [1:0] state;
    reg [7:0] data_temp;
    reg [2:0] index;
    reg tx_temp, tx_ready_temp;


    assign tx = tx_temp;
    assign tx_ready = tx_ready_temp;
    


    always @(posedge clk or negedge reset) begin

        if(!reset)begin
            tx_temp <= 1'b1;
            state <= IDLE;
            index <= 4'd0;
            tx_ready_temp <= 1'b1;
        end
        else 
            case (state)
                IDLE: begin
                    if(tx_start) begin
                        data_temp <= data_in;
                        //tx_temp <= 1'b0;
                        index <= 3'd0;
                        tx_ready_temp <= 1'b0;
                        state <= START;
                    end
                    else begin
                        state <= IDLE;
                        tx_ready_temp <= 1'b1;
                    end
                end

                START: begin
                    if(tx_tick)begin
                        tx_temp <= 1'b0;
                        state <= DATA_T;
                    end
                    else
                        state <= START;  
                end

                DATA_T: begin
                    if(tx_tick)begin
                        tx_temp <= data_temp[index];
                        index <= index + 1'b1;
                        if(index==3'd7)
                            state <= STOP
                    end
                    else
                        state <= DATA_T;
                end
                
                STOP:begin
                    if(tx_tick) begin
                        tx_temp <= 1'b1;
                        state <= IDLE;
                        tx_ready <= 1'b1;
                    end
                    else
                        state <= STOP;
                    end

                default: state <= IDLE;
            endcase

    end




endmodule