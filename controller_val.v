`timescale 1ns/1ps
module controller_val_tb;
    reg  reset, enable, input_a, input_b;
    wire y;

    controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    initial begin
        // V1: normal case T08 (expected y = 1)
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("V1 reset=%b enable=%b a=%b b=%b  y=%b  (expected 1)", reset, enable, input_a, input_b, y);

        // V2: reset override, case T16 (expected y = 0)
        reset = 1; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("V2 reset=%b enable=%b a=%b b=%b  y=%b  (expected 0)", reset, enable, input_a, input_b, y);

        // V3: missing input, input_b unknown (expected y = x)
        reset = 0; enable = 1; input_a = 1; input_b = 1'bx;
        #10;
        $display("V3 reset=%b enable=%b a=%b b=%b  y=%b  (expected x)", reset, enable, input_a, input_b, y);

        // V4: input_a unknown but enable = 0 (expected y = 0)
        reset = 0; enable = 0; input_a = 1'bx; input_b = 1;
        #10;
        $display("V4 reset=%b enable=%b a=%b b=%b  y=%b  (expected 0)", reset, enable, input_a, input_b, y);

        // V5: constraint violation, reset undriven (expected y = x)
        reset = 1'bz; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("V5 reset=%b enable=%b a=%b b=%b  y=%b  (expected x)", reset, enable, input_a, input_b, y);

        $stop;
    end
endmodule
