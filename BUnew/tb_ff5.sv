module ff5_tb;
  // Tín hiệu điều khiển
  logic i_clk, i_rst;

  // Đầu vào cho DUT
  logic [11:0] u, o_add;
  logic [15:0] CL, CH;

  // Đầu ra từ DUT
  logic [11:0] uct1, o_addgs1;
  logic [15:0] CL2, CH2;

  // Gọi module ff5
  ff5 dut (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .u(u),
    .o_add(o_add),
    .CL(CL),
    .CH(CH),
    .uct1(uct1),
    .o_addgs1(o_addgs1),
    .CL2(CL2),
    .CH2(CH2)
  );

  // Clock 10ns (100MHz)
  always #5 i_clk = ~i_clk;

  // Test logic
  initial begin
    // Khởi tạo
    i_clk = 0;
    i_rst = 1;
    u = 0;
    o_add = 0;
    CL = 0;
    CH = 0;

    // Đợi vài chu kỳ để reset
    repeat (2) @(posedge i_clk);
    i_rst = 0;

    // Gán giá trị mới
    u      = 12'hA55;
    o_add  = 12'h123;
    CL     = 16'hFACE;
    CH     = 16'hBEEF;

    @(posedge i_clk);  // Đợi 1 chu kỳ

    // Bây giờ dữ liệu đã được chốt
    $display("== Chu kỳ 1 ==");
    $display("uct1 = 0x%h (expect 0xA55)", uct1);
    $display("o_addgs1 = 0x%h (expect 0x123)", o_addgs1);
    $display("CL2 = 0x%h (expect 0xFACE)", CL2);
    $display("CH2 = 0x%h (expect 0xBEEF)", CH2);

    // Gán giá trị mới
    u      = 12'h111;
    o_add  = 12'h222;
    CL     = 16'h3333;
    CH     = 16'h4444;

    @(posedge i_clk);

    // Kiểm tra chu kỳ 2
    $display("== Chu kỳ 2 ==");
    $display("uct1 = 0x%h (expect 0x111)", uct1);
    $display("o_addgs1 = 0x%h (expect 0x222)", o_addgs1);
    $display("CL2 = 0x%h (expect 0x3333)", CL2);
    $display("CH2 = 0x%h (expect 0x4444)", CH2);

    // Kết thúc
    $finish;
  end
endmodule
