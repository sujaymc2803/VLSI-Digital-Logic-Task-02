// SWYNEX VLSI Design Internship - Task 02
// Combinational logic module derived from the supplied practice data.

module logic_module (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);

    assign output_y = (~reset) & enable & input_a & input_b;

endmodule
