`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Open-Source / Academic Project
// Engineer: Sarajwanth M
//
// Project Name: 4-bit ALU with Flags
// File Name: tb_alu.v
// Target Device: Simulation (Vivado / GTKWave)
// Tool Version: Vivado 2023.x
// Description: 
//  - Testbench for verifying the functionality of 4-bit ALU.
//  - Tests arithmetic, logical, and shift operations.
//  - Displays the output, carry, and zero flags in simulation console.
//
// Created on: August 2025
//////////////////////////////////////////////////////////////////////////////////

module tb_alu;

    reg [3:0] A, B;
    reg [2:0] ALU_Sel;
    wire [3:0] ALU_Out;
    wire CarryOut, Zero;

    // Instantiate the ALU module
    alu uut(
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .CarryOut(CarryOut),
        .Zero(Zero)
    );

    initial begin
        $monitor("Time=%0t | A=%b | B=%b | Sel=%b | Out=%b | Carry=%b | Zero=%b",
                  $time, A, B, ALU_Sel, ALU_Out, CarryOut, Zero);

        // ----------------------
        // Test Case 1: Addition
        // ----------------------
        A = 4'b1111; B = 4'b0001; ALU_Sel = 3'b000; #100;

        // ----------------------
        // Test Case 2: Subtraction
        // ----------------------
        A = 4'b0010; B = 4'b0100; ALU_Sel = 3'b001; #100;

        // ----------------------
        // Test Case 3: Multiplication
        // ----------------------
        A = 4'b1111; B = 4'b0011; ALU_Sel = 3'b010; #100;

        // ----------------------
        // Test Case 4: AND
        // ----------------------
        A = 4'b1010; B = 4'b1100; ALU_Sel = 3'b011; #100;

        // ----------------------
        // Test Case 5: OR
        // ----------------------
        A = 4'b1010; B = 4'b0101; ALU_Sel = 3'b100; #100;

        // ----------------------
        // Test Case 6: XOR
        // ----------------------
        A = 4'b1111; B = 4'b1010; ALU_Sel = 3'b101; #100;

        // ----------------------
        // Test Case 7: Shift Left
        // ----------------------
        A = 4'b1001; B = 4'b0000; ALU_Sel = 3'b110; #100;

        // ----------------------
        // Test Case 8: Shift Right
        // ----------------------
        A = 4'b1001; B = 4'b0000; ALU_Sel = 3'b111; #100;

        $finish;
    end

endmodule
