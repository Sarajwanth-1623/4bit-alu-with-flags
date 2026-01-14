`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Open-Source / Academic Project
// Engineer: Sarajwanth M
// 
// Project Name: 4-bit ALU with Flags
// File Name: alu.v
// Target Device: Simulation (Vivado / GTKWave)
// Tool Version: Vivado 2023.x
// Description: 
//  - This module implements a 4-bit Arithmetic Logic Unit (ALU) supporting 
//    arithmetic, logic, and shift operations. 
//  - Outputs include Carry and Zero flags for status indication.
//
// Operations:
//  000 -> Addition
//  001 -> Subtraction
//  010 -> Multiplication
//  011 -> AND
//  100 -> OR
//  101 -> XOR
//  110 -> Logical Shift Left
//  111 -> Logical Shift Right
//
// Created on: August 2025
//////////////////////////////////////////////////////////////////////////////////

module alu(
    input [3:0] A, B, 
    input [2:0] ALU_Sel,
    output [3:0] ALU_Out,
    output CarryOut,
    output Zero
    );
    
    reg [3:0] ALU_Result;
    reg Carry;
    
    assign ALU_Out = ALU_Result;
    assign CarryOut = Carry;
    assign Zero = (ALU_Result == 4'b0000);   // Zero flag

    always @(*) begin
        Carry = 0;   // default no carry
        case(ALU_Sel)
        3'b000: {Carry, ALU_Result} = A + B;             // ADD
        3'b001: {Carry, ALU_Result} = A - B;             // SUB
        3'b010: begin ALU_Result = A * B; Carry = 0; end // MUL
        3'b011: ALU_Result = A & B;                      // AND
        3'b100: ALU_Result = A | B;                      // OR
        3'b101: ALU_Result = A ^ B;                      // XOR
        3'b110: begin ALU_Result = A << 1; Carry = A[3]; end // LSL
        3'b111: begin ALU_Result = A >> 1; Carry = A[0]; end // LSR
        default: {Carry, ALU_Result} = A + B;
      endcase
   end 
endmodule
