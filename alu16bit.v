module alu_16bit (
    input  [15:0] A, B,
    input  [3:0] ALU_sel,
    output reg [15:0] result,
    output reg carry_out
);

reg [16:0] tmp;

always @(*) begin

    tmp = 17'b0;
    result = 16'b0;
    carry_out = 1'b0;

    case (ALU_sel)

        4'b0000: tmp = A + B;
        4'b0001: tmp = A - B;
        4'b0010: tmp = A & B;
        4'b0011: tmp = A | B;
        4'b0100: tmp = A ^ B;
        4'b0101: tmp = ~A;
        4'b0110: tmp = A << 1;
        4'b0111: tmp = A >> 1;
        4'b1000: tmp = A + 1;
        4'b1001: tmp = A - 1;
        4'b1010: tmp = ~(A & B);
        4'b1011: tmp = ~(A | B);
        4'b1100: tmp = ~(A ^ B);
        4'b1101: tmp = A;
        4'b1110: tmp = B;
        4'b1111: tmp = 0;

        default: tmp = 0;

    endcase

    result = tmp[15:0];
    carry_out = tmp[16];

end

endmodule
