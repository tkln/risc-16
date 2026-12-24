`timescale 1us/100ns

module top;
    reg rst_n = 1;
    reg clk = 0;

    cpu cpu(clk, rst_n);
    wire [15:0] regs [0:15];

    for (genvar i = 0; i < 16; ++i) begin
        assign regs[i] = cpu.cpu[i * 16 +: 16];
    end

    initial begin 
        $dumpfile("top.vcd");
        $dumpvars(0, top);
        #1 rst_n = 0;
        #1 rst_n = 1;
        #10 $finish;
    end

    always #0.5 clk = !clk;
endmodule
