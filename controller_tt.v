`timescale 1ns/1ps
module truth_table_tb;
    reg        reset, enable, input_a, input_b;
    wire       y;
    reg  [3:0] count;
    reg  [15:0] expected;
    integer    k, fails;

    controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    initial begin
        expected = 16'b0000_0000_1000_0000;
        fails = 0;
        $display("case  reset enable input_a input_b | y  expected  result");
        $display("---------------------------------------------------------");
        for (k = 0; k < 16; k = k + 1) begin
            count = k;
            {reset, enable, input_a, input_b} = count;
            #10;
            if (y === expected[count]) begin
                $display("T%02d     %b      %b       %b       %b    | %b     %b      PASS",
                         k+1, reset, enable, input_a, input_b, y, expected[count]);
            end else begin
                $display("T%02d     %b      %b       %b       %b    | %b     %b      FAIL",
                         k+1, reset, enable, input_a, input_b, y, expected[count]);
                fails = fails + 1;
            end
        end
        $display("---------------------------------------------------------");
        $display("%0d of 16 passed", 16 - fails);
        $stop;
    end
endmodule
