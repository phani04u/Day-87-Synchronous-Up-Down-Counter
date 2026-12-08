`timescale 1ns / 1ps

module syn_up_down_counter_tb;

    reg        clk, rst, up_down;
    wire [2:0] q;

    sync_up_down_counter UUT (
        .clk(clk),
        .rst(rst),
        .up_down(up_down),
        .q(q)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        // Assert active-high synchronous reset first
        up_down = 1'b1;
        rst     = 1'b1;
        #12;              // Covers a posedge clk (t = 10 ns) -> q becomes 3'b000

        rst     = 1'b0;   // Deassert reset -> count UP (0 -> 1 -> ... -> 7 -> 0)
        #80;

        up_down = 1'b0;   // Switch to DOWN count
        #80;

        up_down = 1'b1;   // Switch back to UP count
        #78;

        rst     = 1'b1;   // Assert synchronous reset mid-count
        #15;              // Covers a posedge clk -> q resets to 3'b000

        rst     = 1'b0;   // Resume counting
        #55;

        $finish;
    end

    initial begin
        $monitor("time=%0t ns | rst=%b | up_down=%b | q=%b (%0d)",
                 $time, rst, up_down, q, q);
    end

endmodule