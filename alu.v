// 4-bit ALU with 16 operations and 4 status flags
// Author : Golda Stephe G S


module alu_4bit (
    input  [3:0] a,             // operand A
    input  [3:0] b,             // operand B
    input  [3:0] opcode,        // operation select
    output reg [3:0] result,    // 4-bit result
    output reg       carry,     // carry out (add/inc), borrow (sub/dec) or bit shifted out
    output reg       zero,      // 1 when result = 0
    output reg       negative,  // MSB of result (negative in signed form)
    output reg       overflow   // signed overflow (add/sub/inc/dec)
);

    // ---------- opcode table ----------
    localparam OP_ADD  = 4'b0000;
    localparam OP_SUB  = 4'b0001;
    localparam OP_AND  = 4'b0010;
    localparam OP_OR   = 4'b0011;
    localparam OP_XOR  = 4'b0100;
    localparam OP_NOT  = 4'b0101;   // NOT A
    localparam OP_NAND = 4'b0110;
    localparam OP_NOR  = 4'b0111;
    localparam OP_XNOR = 4'b1000;
    localparam OP_INC  = 4'b1001;   // A + 1
    localparam OP_DEC  = 4'b1010;   // A - 1
    localparam OP_SHL  = 4'b1011;   // shift A left by 1
    localparam OP_SHR  = 4'b1100;   // shift A right by 1
    localparam OP_ROL  = 4'b1101;   // rotate A left by 1
    localparam OP_ROR  = 4'b1110;   // rotate A right by 1
    localparam OP_CMP  = 4'b1111;   // compare: result[1]=A>B, result[0]=A<B, zero=1 if equal

    reg [4:0] tmp;   // 5-bit temp so the carry/borrow bit is not lost

    always @(*) begin
        // defaults (avoid latches)
        tmp      = 5'b00000;
        result   = 4'b0000;
        carry    = 1'b0;
        overflow = 1'b0;

        case (opcode)
            OP_ADD: begin
                tmp      = {1'b0, a} + {1'b0, b};
                result   = tmp[3:0];
                carry    = tmp[4];
                overflow = (a[3] == b[3]) && (result[3] != a[3]);
            end
            OP_SUB: begin
                tmp      = {1'b0, a} - {1'b0, b};
                result   = tmp[3:0];
                carry    = tmp[4];                       // 1 = borrow (A < B)
                overflow = (a[3] != b[3]) && (result[3] != a[3]);
            end
            OP_AND:  result = a & b;
            OP_OR:   result = a | b;
            OP_XOR:  result = a ^ b;
            OP_NOT:  result = ~a;
            OP_NAND: result = ~(a & b);
            OP_NOR:  result = ~(a | b);
            OP_XNOR: result = ~(a ^ b);
            OP_INC: begin
                tmp      = {1'b0, a} + 5'd1;
                result   = tmp[3:0];
                carry    = tmp[4];
                overflow = (a == 4'b0111);               // +7 -> -8
            end
            OP_DEC: begin
                tmp      = {1'b0, a} - 5'd1;
                result   = tmp[3:0];
                carry    = tmp[4];
                overflow = (a == 4'b1000);               // -8 -> +7
            end
            OP_SHL: begin result = {a[2:0], 1'b0}; carry = a[3]; end
            OP_SHR: begin result = {1'b0, a[3:1]}; carry = a[0]; end
            OP_ROL: result = {a[2:0], a[3]};
            OP_ROR: result = {a[0], a[3:1]};
            OP_CMP: result = {2'b00, (a > b), (a < b)};
            default: result = 4'b0000;
        endcase

        zero     = (result == 4'b0000);
        negative = result[3];
    end

endmodule