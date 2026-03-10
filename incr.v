// this is an incrementer to be able to move PC to next instruction

module incrementer (
    input wire [31:0] pcin,  // input wire
    output wire [31:0] pcout // output wire
    );
    assign pcout = pcin + 1;
endmodule 