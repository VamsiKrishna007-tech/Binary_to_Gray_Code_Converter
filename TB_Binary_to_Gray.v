`timescale 1ns/1ps

module tb_binary_to_gray;

parameter N = 4;

reg  [N-1:0] binary;
wire [N-1:0] gray;

integer i;

// DUT
binary_to_gray #(N) dut (
    .binary(binary),
    .gray(gray)
);

initial begin

    $display("Binary  Gray");
    $display("----------------");

    for (i = 0; i < (1<<N); i = i + 1) begin
        binary = i;
        #5;
        $display("%b   %b", binary, gray);
    end

    $finish;

end

endmodule