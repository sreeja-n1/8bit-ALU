//==============================================================
// 8-bit ALU
//==============================================================
module alu_8bit (
    input  [7:0] A, B,
    input  [3:0] ALU_Sel,
    output reg [7:0] ALU_Out,
    output reg CarryOut,
    output Zero
);
    wire [8:0] tmp;  // for arithmetic with carry

    assign tmp = {1'b0, A} + {1'b0, B};

    always @(*) begin
        case (ALU_Sel)
            4'b0000: {CarryOut, ALU_Out} = A + B;          // ADD
            4'b0001: {CarryOut, ALU_Out} = A - B;          // SUB
            4'b0010: begin CarryOut = 0; ALU_Out = A & B; end // AND
            4'b0011: begin CarryOut = 0; ALU_Out = A | B; end // OR
            4'b0100: begin CarryOut = 0; ALU_Out = A ^ B; end // XOR
            4'b0101: begin CarryOut = 0; ALU_Out = ~(A | B); end // NOR
            4'b0110: begin CarryOut = 0; ALU_Out = (A < B) ? 8'd1 : 8'd0; end // SLT
            4'b0111: begin CarryOut = 0; ALU_Out = A << 1; end // Logical Shift Left
            4'b1000: begin CarryOut = 0; ALU_Out = A >> 1; end // Logical Shift Right
            default: begin CarryOut = 0; ALU_Out = 8'b00000000; end
        endcase
    end

    assign Zero = (ALU_Out == 8'd0) ? 1'b1 : 1'b0;

endmodule
