`timescale 1ns / 1ps

module tb_rca_4bit;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;

    integer i, j, k;
    reg [4:0] expected;

    rca_4bit dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("rca_4bit.vcd");
        $dumpvars(0, tb_rca_4bit);

        $display("Starting Exhaustive Verification of 4-Bit Ripple Carry Adder...");

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin
                    a = i[3:0];
                    b = j[3:0];
                    cin = k[0];
                    #10;

                    expected = a + b + cin;
                    if ({cout, sum} !== expected) begin
                        $display("FAIL at time %0t: a=%b, b=%b, cin=%b | Got=%b, Expected=%b",
                                 $time, a, b, cin, {cout, sum}, expected);
                        $stop;
                    end
                end
            end
        end

        $display("SUCCESS: All 512 test vectors passed with zero errors!");
        $finish;
    end
endmodule
