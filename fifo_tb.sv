`include "assertions.sv"
`include "coverage.sv"

module fifo_tb;

    logic clk, rst, wr_en, rd_en;
    logic [7:0] din, dout;
    logic full, empty;

    fifo dut(.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en),
             .din(din), .dout(dout), .full(full), .empty(empty));

    // Clock generation
    always #5 clk = ~clk;

    // Push task
    task push(input byte data);
        if (!full) begin
            wr_en = 1;
            din = data;
            #10;
            wr_en = 0;
        end
    endtask

    // Pop task
    task pop();
        rd_en = 1;
        #10;
        rd_en = 0;
    endtask

    initial begin
        clk = 0; rst = 1; wr_en = 0; rd_en = 0;
        #20 rst = 0;

        // Directed tests
        repeat (5) begin
            push($random);
        end

        repeat (3) begin
            pop();
        end

        // Randomized tests
        repeat (10) begin
            if ($urandom_range(0,1))
                push($random);
            else
                pop();
        end

        $finish;
    end

endmodule