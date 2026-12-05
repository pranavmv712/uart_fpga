//clock fre1q = 50Mhz
//baud rate = 9600bits/sec

module baud_generator (input clk,
                       input reset,
                       output tx_tick,
                       output rx_tick);


    
    reg [12:0] tx_tick_temp; // 13 bits needed for couting till 5208
    reg [8:0] rx_tick_temp; // 9 bits required for couting till 326

    assign tx_tick = tx_tick_temp;
    assign rx_tick = rx_tick_temp;

    always @(posedge clk  or negedge reset) begin
        if(!reset)
            tx_tick_temp <= 13'd0;
        else if(tx_tick_temp==5207)
            tx_tick_temp <= 13'd0;
        else
            tx_tick_temp <= tx_tick_temp+1'b1;
    end


    always @(posedge clk or negedge reset)begin
        
        if(!reset)
            rx_tick_temp <= 9'd0;
        else if(rx_tick_temp==325)
            rx_tick_temp <= 9'd0;
        else    
            rx_tick_temp <= tx_tick_temp+1'b1;
    end

    
endmodule