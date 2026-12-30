// Functional simulation with integer millivolts. No analog timing or offset model.
module ics55_cmp_mv(input wire enabled, hys, input wire [15:0] inp_mv, inn_mv,
                    output reg decision);
    always @* begin
        if (!enabled) decision = 0;
        else if (!hys) decision = inp_mv > inn_mv;
        else if (inp_mv >= inn_mv + 5) decision = 1;
        else if (inn_mv >= inp_mv + 5) decision = 0;
    end
endmodule
