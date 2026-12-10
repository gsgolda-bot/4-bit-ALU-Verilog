// Self-checking testbench for alu_4bit
// Prints PASS / FAIL for every test and a final summary

`timescale 1ns/1ps

module tb_alu_4bit;

    reg  [3:0] a, b, opcode;
    wire [3:0] result;
    wire       carry, zero, negative, overflow;

    integer pass_count, fail_count;

    // opcodes (same as the design)
    localparam ADD  = 4'b0000, SUB  = 4'b0001, AND_ = 4'b0010, OR_  = 4'b0011,
               XOR_ = 4'b0100, NOT_ = 4'b0101, NAND_= 4'b0110, NOR_ = 4'b0111,
               XNOR_= 4'b1000, INC  = 4'b1001, DEC  = 4'b1010, SHL  = 4'b1011,
               SHR  = 4'b1100, ROL  = 4'b1101, ROR  = 4'b1110, CMP  = 4'b1111;

    // device under test
    alu_4bit uut (
        .a(a), .b(b), .opcode(opcode),
        .result(result), .carry(carry), .zero(zero),
        .negative(negative), .overflow(overflow)
    );

    // apply inputs, wait, compare result + all 4 flags
    task run;
        input [3:0]  ta, tb, top, exp_r;
        input        exp_c, exp_z, exp_n, exp_v;
        input [8*12-1:0] name;
        begin
            a = ta; b = tb; opcode = top;
            #10;
            if ({result, carry, zero, negative, overflow} === {exp_r, exp_c, exp_z, exp_n, exp_v}) begin
                pass_count = pass_count + 1;
                $display("PASS | %s | A=%b B=%b | RES=%b C=%b Z=%b N=%b V=%b",
                         name, a, b, result, carry, zero, negative, overflow);
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL | %s | A=%b B=%b | got RES=%b C=%b Z=%b N=%b V=%b | expected RES=%b C=%b Z=%b N=%b V=%b",
                         name, a, b, result, carry, zero, negative, overflow,
                         exp_r, exp_c, exp_z, exp_n, exp_v);
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_4bit);
        pass_count = 0; fail_count = 0;
        a = 0; b = 0; opcode = 0;
        #10;

        $display("---------------- 4-bit ALU TEST ----------------");
        //  A        B        OP    RES      C Z N V   NAME
        run(4'd3,  4'd4,  ADD,  4'b0111, 0,0,0,0, "ADD 3+4");
        run(4'd15, 4'd1,  ADD,  4'b0000, 1,1,0,0, "ADD 15+1");
        run(4'd7,  4'd1,  ADD,  4'b1000, 0,0,1,1, "ADD 7+1");
        run(4'd7,  4'd2,  SUB,  4'b0101, 0,0,0,0, "SUB 7-2");
        run(4'd3,  4'd5,  SUB,  4'b1110, 1,0,1,0, "SUB 3-5");
        run(4'd6,  4'd6,  SUB,  4'b0000, 0,1,0,0, "SUB 6-6");
        run(4'b1100, 4'b1010, AND_,  4'b1000, 0,0,1,0, "AND");
        run(4'b1100, 4'b1010, OR_,   4'b1110, 0,0,1,0, "OR");
        run(4'b1100, 4'b1010, XOR_,  4'b0110, 0,0,0,0, "XOR");
        run(4'b1010, 4'b0000, NOT_,  4'b0101, 0,0,0,0, "NOT A");
        run(4'b1100, 4'b1010, NAND_, 4'b0111, 0,0,0,0, "NAND");
        run(4'b1100, 4'b1010, NOR_,  4'b0001, 0,0,0,0, "NOR");
        run(4'b1100, 4'b1010, XNOR_, 4'b1001, 0,0,1,0, "XNOR");
        run(4'b0111, 4'b0000, INC,   4'b1000, 0,0,1,1, "INC 7");
        run(4'b1111, 4'b0000, INC,   4'b0000, 1,1,0,0, "INC 15");
        run(4'b0000, 4'b0000, DEC,   4'b1111, 1,0,1,0, "DEC 0");
        run(4'b1000, 4'b0000, DEC,   4'b0111, 0,0,0,1, "DEC -8");
        run(4'b1011, 4'b0000, SHL,   4'b0110, 1,0,0,0, "SHL");
        run(4'b1011, 4'b0000, SHR,   4'b0101, 1,0,0,0, "SHR");
        run(4'b1001, 4'b0000, ROL,   4'b0011, 0,0,0,0, "ROL");
        run(4'b1001, 4'b0000, ROR,   4'b1100, 0,0,1,0, "ROR");
        run(4'd5,  4'd5,  CMP,  4'b0000, 0,1,0,0, "CMP A=B");
        run(4'd9,  4'd3,  CMP,  4'b0010, 0,0,0,0, "CMP A>B");
        run(4'd2,  4'd6,  CMP,  4'b0001, 0,0,0,0, "CMP A<B");

        $display("------------------------------------------------");
        $display("TOTAL: PASS = %0d, FAIL = %0d", pass_count, fail_count);
        if (fail_count == 0) $display("ALL TESTS PASSED");
        $display("------------------------------------------------");
        $finish;
    end

endmodule