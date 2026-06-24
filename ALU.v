// =========================================================================
// Module Name: alu
// Description: Synthesizable 4-Bit Arithmetic Logic Unit (ALU) with Flags
// Supported Ops: ADD, SUB, AND, OR, XOR, NOT, SLL, SRL
// Target Tools: Intel Quartus II / ModelSim
// =========================================================================

module alu (
    input  wire [3:0] A,        // 4-bit Operand A
    input  wire [3:0] B,        // 4-bit Operand B
    input  wire [2:0] OpCode,   // 3-bit Operation Selection Control
    output reg  [3:0] Y,        // 4-bit ALU Result Output
    output reg        C,        // Carry-Out Flag (Arithmetic operations)
    output reg        Z,        // Zero Flag (Active high when Y == 4'b0000)
    output reg        V         // Overflow Flag (Signed arithmetic boundary checks)
);

    reg [4:0] ext_result; // Extended container to reliably parse carry bits

    always @(*) begin
        // Reset defaults to prevent inferring unwanted hardware latches
        C = 1'b0;
        V = 1'b0;
        ext_result = 5'b0;
        
        case(OpCode)
            3'b000: begin // ADD Operation
                ext_result = {1'b0, A} + {1'b0, B};
                Y = ext_result[3:0];
                C = ext_result[4]; // Extract structural carry out bit
                // Overflow happens if signs of inputs match but sign of result is different
                V = (A[3] == B[3]) && (Y[3] != A[3]);
            end
            
            3'b001: begin // SUB Operation
                ext_result = {1'b0, A} - {1'b0, B};
                Y = ext_result[3:0];
                C = ext_result[4]; // Extract structural borrow/carry out bit
                // Overflow happens if signs of inputs are opposite and result flips
                V = (A[3] != B[3]) && (Y[3] != A[3]);
            end
            
            3'b010: Y = A & B;  // Bitwise AND
            3'b011: Y = A | B;  // Bitwise OR
            3'b100: Y = A ^ B;  // Bitwise XOR
            3'b101: Y = ~A;     // Bitwise NOT (Invert A)
            3'b110: Y = A << 1; // Logical Shift Left
            3'b111: Y = A >> 1; // Logical Shift Right
            
            default: Y = 4'b0000;
        endcase
        
        // Zero Flag Assignment
        Z = (Y == 4'b0000) ? 1'b1 : 1'b0;
    end

endmodule
