// multiplexer

module mux (
    output wire [31:0] y, // one output wire
    input wire [31:0]  a, // two input wires
                       b,
    input wire sel        // select input
    );

    assign y = sel ? a : b; // ternary 
endmodule // mux


