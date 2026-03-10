module bin_to_7seg(
    input  [3:0] SW,        // Input biner 4-bit
    output reg [7:0] SEG,   // a,b,c,d,e,f,g,dp
    output reg [3:0] DIG    // Digit enable
);

always @(*) begin
    // Aktifkan hanya digit 1 (aktif LOW)
    DIG = 4'b1110; // DIG1 aktif

    case (SW)
        4'h0: SEG = 8'b11000000; // 0
        4'h1: SEG = 8'b11111001; // 1
        4'h2: SEG = 8'b10100100; // 2
        4'h3: SEG = 8'b10110000; // 3
        4'h4: SEG = 8'b10011001; // 4
        4'h5: SEG = 8'b10010010; // 5
        4'h6: SEG = 8'b10000010; // 6
        4'h7: SEG = 8'b11111000; // 7
        4'h8: SEG = 8'b10000000; // 8
        4'h9: SEG = 8'b10010000; // 9
        4'hA: SEG = 8'b10001000; // A
        4'hB: SEG = 8'b10000011; // b
        4'hC: SEG = 8'b11000110; // C
        4'hD: SEG = 8'b10100001; // d
        4'hE: SEG = 8'b10000110; // E
        4'hF: SEG = 8'b10001110; // F
        default: SEG = 8'b11000000; // Blank
    endcase
end

endmodule