`timescale 1ns/1ps
module controller_tb;
    reg  reset, enable, input_a, input_b;
    wire y;
    reg  [15:0] expected;     // expected[i] = answer for case T(i+1)
    integer i, fails;

    controller dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    initial begin
        // From practice-data.csv, T01..T16. Only T08 is 1.
        expected = 16'b0000_0000_1000_0000;
        fails = 0;
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            if (y !== expected[i]) begin
                $display("FAIL T%02d: inputs=%b expected=%b got=%b",
                         i+1, i[3:0], expected[i], y);
                fails = fails + 1;
            end else
                $display("PASS T%02d: inputs=%b output=%b", i+1, i[3:0], y);
        end
        $display("%0d/16 passed", 16 - fails);
        $stop;
    end
endmodule
