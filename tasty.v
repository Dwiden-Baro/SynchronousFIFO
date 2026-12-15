`timescale 1ns/1ps

module tb_fifo;
    reg clk, rst, wr_en, rd_en;
    reg [7:0] buf_in;
    wire [7:0] buf_out;
    wire buf_empty;
    wire buf_full;
    wire [6:0] fifo_counter;
    
    FIFO dut( .clk(clk),
        .rst(rst),
        .buf_in(buf_in),
        .buf_out(buf_out),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .buf_empty(buf_empty),
        .buf_full(buf_full),
        .fifo_counter(fifo_counter)
    );

    initial begin
    $dumpfile("fifo.vcd");
    $dumpvars(0, tb_fifo);
end
    always #5 clk=~clk;

    initial begin
        clk = 0;
        rst =1;
        wr_en = 0;
        rd_en = 0;
        buf_in = 0;

        repeat(2)@(posedge clk);
        rst =0 ;

        for(integer i = 0; i<64; i++)begin
            @(posedge clk);
            wr_en =1;
            buf_in = i;
        end

        @(posedge clk);
        wr_en=0;

         if (!buf_full)
            $display("ERROR: FIFO should be full");
        else
            $display("PASS: FIFO is full");

        for(integer i=0; i<64; i++) begin
            @(posedge clk);
            rd_en=1;
            #1;
            $display("read %0d: data=%0d", i, buf_out);

        end

        @(posedge clk);
        rd_en=0;

         if (!buf_empty)
            $display("ERROR: FIFO should be empty");
        else
            $display("PASS: FIFO is empty");

        $finish;
    end
    endmodule

