`timescale 1ns/1ps

module tb_top_bridge;

reg hclk;
reg hresetn;

wire [31:0] haddr;
wire [31:0] hwdata;
wire [31:0] hrdata;
wire [31:0] paddr;
wire [31:0] pwdata;
wire [31:0] prdata;

wire [1:0] hresp;
wire [1:0] htrans;

wire [2:0] psel;

wire hwrite;
wire hreadyin;
wire hreadyout;

wire pwrite;
wire penable;

initial begin
    $dumpfile("ahb_apb.vcd");
    $dumpvars(0,tb_top_bridge);
end

AHB_Master ahb_master(
    .hclk(hclk),
    .hresetn(hresetn),
    .hreadyout(hreadyout),
    .hrdata(hrdata),
    .haddr(haddr),
    .hwdata(hwdata),
    .hwrite(hwrite),
    .hreadyin(hreadyin),
    .htrans(htrans)
);

Bridge_Top bridge(
    .hclk(hclk),
    .hresetn(hresetn),
    .hwrite(hwrite),
    .hreadyin(hreadyin),
    .htrans(htrans),
    .haddr(haddr),
    .hwdata(hwdata),
    .prdata(prdata),
    .hrdata(hrdata),
    .hresp(hresp),
    .hreadyout(hreadyout),
    .pwrite(pwrite),
    .penable(penable),
    .psel(psel),
    .paddr(paddr),
    .pwdata(pwdata)
);

APB_Interface apb_if(
    .pwrite(pwrite),
    .penable(penable),
    .psel(psel),
    .paddr(paddr),
    .pwdata(pwdata),
    .prdata(prdata)
);

initial
begin
    hclk = 0;
    forever #10 hclk = ~hclk;
end

task reset;
begin
    hresetn = 0;
    #40;
    hresetn = 1;
end
endtask

initial
begin

    reset();

    #40;
    ahb_master.single_write();

    #100;
    ahb_master.single_read();

    #100;
    ahb_master.burst_write();

    #500;

    $stop;

end

endmodule
