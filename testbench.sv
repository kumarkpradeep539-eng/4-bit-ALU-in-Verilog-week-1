`timescale 1ns/1ps

module tb_ripple_carry_adder;

reg [3:0] A, B;
reg Cin;

wire [3:0] Sum;
wire Cout;

reg [4:0] expected;

integer i, j, k;
integer errors;

ripple_carry_adder uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_ripple_carry_adder);

    errors = 0;

    $display("A    B    Cin | Cout Sum");

    for(i = 0; i < 16; i = i + 1) begin
        for(j = 0; j < 16; j = j + 1) begin
            for(k = 0; k < 2; k = k + 1) begin

                A = i;
                B = j;
                Cin = k;

                #10;

                expected = {1'b0,A} + {1'b0,B} + Cin;

                if({Cout,Sum} !== expected) begin
                    errors = errors + 1;

                    $display("FAIL: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                    A, B, Cin, expected, {Cout,Sum});
                end

            end
        end
    end

    if(errors == 0)
        $display("PASS: All 512 combinations verified!");
    else
        $display("FAIL: %0d errors found", errors);

    $finish;

end

endmodule