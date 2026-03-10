// brings all the modules together 

`include "mux.v" 
`include "mem.v"
`include "incr.v"
`include "if_id.v"
`include "pc_mod.v"


// declaring instance of I_FETCH
module I_FETCH ( 
    output wire [31:0] IF_ID_instr,  // 32 bits
    output wire [31:0] IF_ID_npc,    // 32 bits
    input wire         EX_MEM_PCSrc, // 1 bit
    input wire [31:0]  EX_MEM_NPC    // 32 bits
    );

// signals
    wire [31:0] PC;
    wire [31:0] dataout;
    wire [31:0] npc, npc_mux;

// instantiations
// use the wires from above to contruct circuit
    mux mux1 (.y(npc_mux),
              .a(EX_MEM_NPC),
              .b(npc),
              .sel(EX_MEM_PCSrc));

    pc_mod pc_mod1 (.PC(PC),
                    .npc(npc_mux));

    memory memoryl (.data(dataout),
                    .addr(PC));

    if_id if_id1 (.instrout(IF_ID_instr),
                  .npcout (IF_ID_npc),
                  .instr(dataout),
                  .npc(npc));

    incrementer incrementer1 (.pcout(npc),
                              .pcin(PC));


    // hooks up entire circuit
    initial begin
        $display ("Time\t PC\t npc\t dataout of MEM\t IF_ID_instr\t IF_ID_npc");
        $monitor ("%0d\t %0d\t %0d\t %h\t %h\t %0d", $time, PC, npc, dataout,IF_ID_instr, IF_ID_npc);
        #20 $finish;
    end

endmodule // I_FETCH