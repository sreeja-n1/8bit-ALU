//==============================================================
// Testbench for 8-bit ALU
//==============================================================
`timescale 1ns / 1ps
module tb_alu_8bit;
    reg [7:0] A, B;
    reg [3:0] ALU_Sel;
    wire [7:0] ALU_Out;
    wire CarryOut;
    wire Zero;
    alu_8bit uut ( .A(A) .B(B),  .ALU_Sel(ALU_Sel), .ALU_Out(ALU_Out),  .CarryOut(CarryOut),  .Zero(Zero)  );
    initial begin
        $dumpfile("alu_8bit.vcd");   // For waveform viewing (if using GTKWave)
        $dumpvars(0, tb_alu_8bit);
        // Test vectors
        A = 8'h0A; B = 8'h02; ALU_Sel = 4'b0000; #10; // ADD
        A = 8'h0A; B = 8'h02; ALU_Sel = 4'b0001; #10; // SUB
        A = 8'h0A; B = 8'h0F; ALU_Sel = 4'b0010; #10; // AND
        A = 8'h0A; B = 8'h0F; ALU_Sel = 4'b0011; #10; // OR
        A = 8'h0A; B = 8'h0F; ALU_Sel = 4'b0100; #10; // XOR
        A = 8'h0A; B = 8'h0F; ALU_Sel = 4'b0101; #10; // NOR
        A = 8'h05; B = 8'h0A; ALU_Sel = 4'b0110; #10; // SLT
        A = 8'h81; B = 8'h00; ALU_Sel = 4'b0111; #10; // Shift Left
        A = 8'h81; B = 8'h00; ALU_Sel = 4'b1000; #10; // Shift Right

        $finish;
    end

    initial begin
        $monitor("Time=%0t | A=%h | B=%h | Sel=%b | Out=%h | Carry=%b | Zero=%b",
                 $time, A, B, ALU_Sel, ALU_Out, CarryOut, Zero);
    end
endmodule
