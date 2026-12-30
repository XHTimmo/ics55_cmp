`timescale 1ns/1ps
module model_tb;
    reg en, hys;
    reg [15:0] a, b;
    wire q;
    ics55_cmp_mv dut(en,hys,a,b,q);
    task point(input integer delta, input bit expected);
        begin a=1000+delta; #1; if (q!==expected) $fatal(1,"delta %d",delta); end
    endtask
    initial begin
        b=1000; en=0; hys=1; point(10,0);
        en=1; point(-10,0); point(4,0); point(5,1); point(0,1); point(-4,1); point(-5,0);
        hys=0; point(1,1); point(-1,0); en=0; point(20,0);
        $display("PASS comparator enable, polarity and hysteresis");
        $finish;
    end
endmodule
