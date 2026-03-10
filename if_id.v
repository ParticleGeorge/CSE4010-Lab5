// determines if this is I or R type instruction

module if_id (
    output reg [31:0] instrout,  // ouput of IF/ID
                       npcout,   // ouput of IF/ID
    input wire [31:0] instr,     // input of IF/ID
                        npc      // input of IF/ID
    );
    initial begin
        instrout <= 0;
        npcout <= 0;
    end
    always @* begin
        #1 instrout <= instr;
            npcout <= npc;
    end
endmodule // if_id

