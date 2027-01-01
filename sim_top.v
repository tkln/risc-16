`timescale 1us/100ns

module sim_top;
    reg rst_n = 1;
    reg clk = 0;

    top top(clk, rst_n);

    initial begin 
        $dumpfile("sim_top.vcd");
        $dumpvars(0, top);
        #1 rst_n = 0;
        #1 rst_n = 1;
        #16 $finish;
    end

    always #0.5 clk = !clk;
endmodule
