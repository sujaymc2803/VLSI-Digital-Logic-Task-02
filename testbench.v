`timescale 1ns/1ps

module logic_module_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;

    integer i;
    integer errors;
    reg expected;

    // Design Under Test
    logic_module dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        errors = 0;

        // Create VCD waveform for EPWave
        $dumpfile("dump.vcd");
        $dumpvars(0, logic_module_tb);

        $display("================================================");
        $display("          TASK 02 - LOGIC MODULE TEST");
        $display("================================================");
        $display("R E A B | Expected | Observed | Result");
        $display("------------------------------------------------");

        // Exhaustively test all 16 binary input combinations
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;

            expected = (~reset) & enable & input_a & input_b;

            if (output_y !== expected) begin
                $display("%b %b %b %b |    %b     |    %b     | FAIL",
                         reset, enable, input_a, input_b,
                         expected, output_y);
                errors = errors + 1;
            end
            else begin
                $display("%b %b %b %b |    %b     |    %b     | PASS",
                         reset, enable, input_a, input_b,
                         expected, output_y);
            end
        end

        $display("------------------------------------------------");
        if (errors == 0)
            $display("ALL 16 TEST CASES PASSED");
        else
            $display("FAILED TEST CASES: %0d", errors);
        $display("================================================");

        #10;
        $finish;
    end

endmodule
