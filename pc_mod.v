// this is what is being incremented from incr
// keeping track of which instruction is being pointed to

module pc_mod (
    output reg [31:0] PC, // output of pc_mod
    input wire [31:0] npc // input of pc_mod
    );

    initial begin
        PC <= 0;
    end
    always @ ( npc) begin
        #1 PC <= npc;
    end

endmodule // pc_mod
