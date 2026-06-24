`timescale 1ns / 1ps

// =========================================================================
// Module Name: alu_tb
// Description: Comprehensive Simulation Testbench for the 4-Bit ALU Module
// =========================================================================

module alu_tb;

    // Inputs to the Device Under Test (DUT)
    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] OpCode;

    // Outputs from the Device Under Test (DUT)
    wire [3:0] Y;
    wire C;
    wire Z;
    wire V;

    // Instantiate the Device Under Test (DUT)
    alu uut (
        .A(A), 
        .B(B), 
        .OpCode(OpCode), 
        .Y(Y), 
        .C(C), 
        .Z(Z), 
        .V(V)
    );

    initial begin
        // Display configuration header in the simulator text terminal
        $display("Time\t A \t B \t OpCode \t Y \t C Z V");
        $monitor("%0dt\t %b \t %b \t %b \t %b \t %b %b %b", $time, A, B, OpCode, Y, C, Z, V);

        // --- Test Case 1: ADD Operation (with Carry Check) ---
        A = 4'b1010; B = 4'b1100; OpCode = 3'b000; #10;
        
        // --- Test Case 2: ADD Operation (with Signed Overflow Check) ---
        // 7 + 1 = 8 (-8 in signed 4-bit) -> Overflow (V) should toggle to 1
        A = 4'b0111; B = 4'b0001; OpCode = 3'b000; #10; 

        // --- Test Case 3: SUB Operation ---
        A = 4'b1000; B = 4'b0011; OpCode = 3'b001; #10;

        // --- Test Case 4: Bitwise AND ---
        A = 4'b1011; B = 4'b1101; OpCode = 3'b010; #10;

        // --- Test Case 5: Bitwise OR ---
        A = 4'b1010; B = 4'b0101; OpCode = 3'b011; #10;

        // --- Test Case 6: Bitwise XOR (Producing Zero) ---
        // Inputs are identical, output will be 0000, Zero (Z) should hit 1
        A = 4'b1111; B = 4'b1111; OpCode = 3'b100; #10; 

        // --- Test Case 7: Bitwise NOT ---
        A = 4'b1010; OpCode = 3'b101; #10;

        // --- Test Case 8: Logical Shift Left ---
        A = 4'b0011; OpCode = 3'b110; #10;

        // --- Test Case 9: Logical Shift Right ---
        A = 4'b1100; OpCode = 3'b111; #10;

        $display("Simulation successfully completed.");
        $finish;
    end
      
endmodule
