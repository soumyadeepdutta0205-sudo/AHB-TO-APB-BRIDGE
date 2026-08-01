module AHB_Slave_Interface(
    input              hclk,
    input              hresetn,
    input              hwrite,
    input              hreadyin,
    input      [1:0]   htrans,
    input      [31:0]  hwdata,
    input      [31:0]  haddr,
    input      [31:0]  prdata,

    output reg [1:0]   hresp,
    output reg [31:0]  hrdata,

    output reg         valid,
    output reg         hwrite_reg,

    output reg [31:0]  haddr_1,
    output reg [31:0]  haddr_2,

    output reg [31:0]  hwdata_1,
    output reg [31:0]  hwdata_2,

    output reg [2:0]   temp_selx
);

always @(posedge hclk or negedge hresetn)
begin
    if(!hresetn)
    begin
        valid      <= 1'b0;
        hwrite_reg <= 1'b0;

        haddr_1    <= 32'd0;
        haddr_2    <= 32'd0;

        hwdata_1   <= 32'd0;
        hwdata_2   <= 32'd0;

        hrdata     <= 32'd0;
        hresp      <= 2'b00;

        temp_selx  <= 3'b000;
    end
    else
    begin

        haddr_2  <= haddr_1;
        haddr_1  <= haddr;

        hwdata_2 <= hwdata_1;
        hwdata_1 <= hwdata;

        hwrite_reg <= hwrite;

        valid <= hreadyin & htrans[1];

        if(!hwrite)
            hrdata <= prdata;

        hresp <= 2'b00;

        case(haddr[31:28])

            4'h8: temp_selx <= 3'b001;

            4'h9: temp_selx <= 3'b010;

            4'hA: temp_selx <= 3'b100;

            default:
                temp_selx <= 3'b000;

        endcase

    end
end

endmodule
