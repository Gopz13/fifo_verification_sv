property no_push_when_full;
    @(posedge clk) disable iff (rst)
        wr_en |-> !full;
endproperty
assert property(no_push_when_full);

property no_pop_when_empty;
    @(posedge clk) disable iff (rst)
        rd_en |-> !empty;
endproperty
assert property(no_pop_when_empty);