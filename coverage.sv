covergroup fifo_cg @(posedge clk);
    coverpoint wr_en;
    coverpoint rd_en;
    coverpoint full;
    coverpoint empty;

    cross wr_en, full;
    cross rd_en, empty;
endgroup

fifo_cg cg = new();