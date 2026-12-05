//clock fre1q = 50Mhz
//baud rate = 9600bits/sec

module baud_generator (input clk,
                       input reset,
                       output tx_tick,
                       output rx_tick);


    
    reg [12:0] tx_tick_temp; // 13 bits needed for couting till 5208
    reg [8:0] rx_tick_temp; // 9 bits required for couting till 326

    reg tx_flag, rx_flag;

    assign tx_tick = tx_flag;
    assign rx_tick = rx_flag;

    always @(posedge clk  or negedge reset) begin
        if(!reset)begin
            tx_tick_temp <= 13'd0;
            tx_flag <= 1'b0;
        end
        else if(tx_tick_temp==5207)begin
            tx_flag <= 1'b1;
            tx_tick_temp <= 13'd0;
        end
        else begin
            tx_flag <= 1'b0;
            tx_tick_temp <= tx_tick_temp+1'b1;
        end
    end


    always @(posedge clk or negedge reset)begin
        
        if(!reset) begin
            rx_flag <= 1'b0;
            rx_tick_temp <= 9'd0;
        end
        else if(rx_tick_temp==325) begin
            rx_flag <= 1'b1;
            rx_tick_temp <= 9'd0;
        end
        else    begin
            rx_flag <= 1'b0;
            rx_tick_temp <= rx_tick_temp+1'b1;
        end
    end

    
endmodule