module Bridge_Top(

    input              hclk,
    input              hresetn,
    input              hwrite,
    input              hreadyin,

    input      [1:0]   htrans,

    input      [31:0]  haddr,
    input      [31:0]  hwdata,
    input      [31:0]  prdata,

    output     [31:0]  hrdata,
    output     [1:0]   hresp,

    output             hreadyout,

    output             pwrite,
    output             penable,

    output     [2:0]   psel,

    output     [31:0]  paddr,
    output     [31:0]  pwdata
);

wire valid;
wire hwrite_reg;

wire [31:0] haddr_1;
wire [31:0] haddr_2;

wire [31:0] hwdata_1;
wire [31:0] hwdata_2;

wire [2:0] temp_selx;

AHB_Slave_Interface ahb_slave(

    .hclk(hclk),
    .hresetn(hresetn),

    .hwrite(hwrite),
    .hreadyin(hreadyin),
    .htrans(htrans),

    .hwdata(hwdata),
    .haddr(haddr),

    .prdata(prdata),

    .hresp(hresp),
    .hrdata(hrdata),

    .valid(valid),
    .hwrite_reg(hwrite_reg),

    .haddr_1(haddr_1),
    .haddr_2(haddr_2),

    .hwdata_1(hwdata_1),
    .hwdata_2(hwdata_2),

    .temp_selx(temp_selx)
);

APB_Controller apb_controller(

    .hclk(hclk),
    .hresetn(hresetn),

    .hwrite(hwrite),
    .hwrite_reg(hwrite_reg),

    .valid(valid),

    .haddr(haddr),
    .haddr_1(haddr_1),
    .haddr_2(haddr_2),

    .hwdata(hwdata),
    .hwdata_1(hwdata_1),
    .hwdata_2(hwdata_2),

    .prdata(prdata),

    .temp_selx(temp_selx),

    .hreadyout(hreadyout),

    .paddr(paddr),
    .pwdata(pwdata),

    .psel(psel),
    .penable(penable),
    .pwrite(pwrite)
);

endmodule
