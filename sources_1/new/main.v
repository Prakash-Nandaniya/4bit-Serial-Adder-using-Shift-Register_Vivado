`timescale 1ns / 1ps

module serialadder (
    input [3:0] DATA,
    input loadA, loadB, start, clk, rst,
    output reg [3:0] regA, regB,
    output co,
    output reg cout_f
);

reg cin;
reg [27:0] count = 0;
wire w1, w2, w3, cout, sum;

assign co = count[27];

always @(posedge clk) begin
    count <= count + 1;
end

// 1 bit FA
assign sum = regA[0] ^ regB[0] ^ cin;
assign w1 = regA[0] & regB[0];
assign w2 = regA[0] & cin;
assign w3 = regB[0] & cin;
assign cout = w1 | w2 | w3;

// 4 bit serial_adder
always @(posedge co) begin
    if (rst) begin
        regA <= 4'b0000;
        regB <= 4'b0000;
        cin <= 1'b0; 
    end
    else if (loadA) begin
        regA <= DATA;
    end
    else if (loadB) begin
        regB <= DATA;
    end
    else if (start) begin
        regB <= {1'b0, regB[3:1]};
        regA <= {sum, regA[3:1]};
        cin <= cout;
        cout_f <= cout;
    end
end

endmodule