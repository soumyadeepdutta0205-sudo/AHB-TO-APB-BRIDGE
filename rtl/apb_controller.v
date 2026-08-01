module APB_Controller(

    input              hclk,
    input              hresetn,

    input              hwrite,
    input              hwrite_reg,
    input              valid,

    input      [31:0]  haddr,
    input      [31:0]  haddr_1,
    input      [31:0]  haddr_2,

    input      [31:0]  hwdata,
    input      [31:0]  hwdata_1,
    input      [31:0]  hwdata_2,

    input      [31:0]  prdata,

    input      [2:0]   temp_selx,

    output reg         hreadyout,

    output reg [31:0]  paddr,
    output reg [31:0]  pwdata,

    output reg [2:0]   psel,
    output reg         penable,
    output reg         pwrite
);

localparam ST_IDLE   = 3'd0;
localparam ST_READ   = 3'd1;
localparam ST_REN    = 3'd2;
localparam ST_WRITE  = 3'd3;
localparam ST_WEN    = 3'd4;

reg [2:0] state;
reg [2:0] next_state;

always @(posedge hclk or negedge hresetn)
begin
    if(!hresetn)
        state <= ST_IDLE;
    else
        state <= next_state;
end

always @(*)
begin

    next_state = state;

    case(state)

        ST_IDLE:
        begin
            if(valid && hwrite)
                next_state = ST_WRITE;

            else if(valid && !hwrite)
                next_state = ST_READ;
        end

        ST_WRITE:
            next_state = ST_WEN;

        ST_WEN:
            next_state = ST_IDLE;

        ST_READ:
            next_state = ST_REN;

        ST_REN:
            next_state = ST_IDLE;

        default:
            next_state = ST_IDLE;

    endcase

end

always @(*)
begin

    paddr     = 32'd0;
    pwdata    = 32'd0;
    psel      = 3'b000;
    penable   = 1'b0;
    pwrite    = 1'b0;
    hreadyout = 1'b1;

    case(state)

        ST_IDLE:
        begin
            hreadyout = 1'b1;
        end

        ST_WRITE:
        begin
            paddr     = haddr_1;
            pwdata    = hwdata_1;
            psel      = temp_selx;
            pwrite    = 1'b1;
            penable   = 1'b0;
            hreadyout = 1'b0;
        end

        ST_WEN:
        begin
            paddr     = haddr_1;
            pwdata    = hwdata_1;
            psel      = temp_selx;
            pwrite    = 1'b1;
            penable   = 1'b1;
            hreadyout = 1'b1;
        end

        ST_READ:
        begin
            paddr     = haddr;
            psel      = temp_selx;
            pwrite    = 1'b0;
            penable   = 1'b0;
            hreadyout = 1'b0;
        end

        ST_REN:
        begin
            paddr     = haddr;
            psel      = temp_selx;
            pwrite    = 1'b0;
            penable   = 1'b1;
            hreadyout = 1'b1;
        end

    endcase

end

endmodule
