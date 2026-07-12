module ram_read (
    input wire sys_clk,
    input wire sys_rst_n,
    input wire read_flag,
    input wire [7:0] q_data,
    output reg read_en,
    output reg [4:0] addr,
    output wire [7:0] data0,
    output wire [7:0] data1,
    output wire [7:0] data2,
    output wire [7:0] data3,
    output wire [7:0] data4,
    output wire [7:0] data5
);

reg [7:0] data[5:0];
reg [3:0] bite;

always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) read_en <= 1'b0;
    else if (read_flag) read_en <= 1'b1;
    else read_en <= 1'b0;
end

always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        bite <= 4'd0;
        addr <= 5'd0;
        data[0] <= 8'd0;
        data[1] <= 8'd0;
        data[2] <= 8'd0;
        data[3] <= 8'd0;
        data[4] <= 8'd0;
        data[5] <= 8'd0;
    end
    else if (read_en) begin
        case (bite)
            4'd0: begin
                addr <= addr + 1;
                bite <= bite + 1;
            end
            4'd1: begin
                addr <= addr + 1;
                bite <= bite + 1;
            end
            4'd2: begin
                addr <= addr + 1;
                data[0] <= q_data;
                bite <= bite + 1;
            end
            4'd3: begin
                addr <= addr + 1;
                data[1] <= q_data;
                bite <= bite + 1;
            end
            4'd4: begin
                addr <= addr + 1;
                data[2] <= q_data;
                bite <= bite + 1;
            end
            4'd5: begin
                addr <= addr + 1;
                data[3] <= q_data;
                bite <= bite + 1;
            end
            4'd6: begin
                data[4] <= q_data;
                bite <= bite + 1;
            end
				4'd7: begin
                data[5] <= q_data;
                bite <= bite + 1;
            end
            default:;
        endcase
    end
	else bite <= 4'd0;
end

assign data0 = data[0];
assign data1 = data[1];
assign data2 = data[2];
assign data3 = data[3];
assign data4 = data[4];
assign data5 = data[5];

endmodule

