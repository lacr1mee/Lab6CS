module tb_adder_7bit;
    reg [6:0] a;
    reg [6:0] b;
    reg cin;
    wire [6:0] sum;
    wire cout;

    reg [7:0] expected_result;
    wire [7:0] actual_result;

    assign actual_result = {cout, sum};

    adder_7bit dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $display("Starting 7-bit adder simulation");
        $display("A \t B \t Cin \t Sum \t Cout \t Expected \t Status");
        $display("------------------------------------------------------------");

        repeat (20) begin
            a = $urandom_range(0, 127); // Випадкове число 0-127 (7 біт)
            b = $urandom_range(0, 127);
            cin = $urandom_range(0, 1);

            #10; 

            expected_result = a + b + cin;

            if (actual_result === expected_result) begin
                $display("%d \t %d \t %b \t %d \t %b \t %d \t PASS", a, b, cin, sum, cout, expected_result);
            end else begin
                $display("%d \t %d \t %b \t %d \t %b \t %d \t FAIL", a, b, cin, sum, cout, expected_result);
            end
        end

        $display("------------------------------------------------------------");
        $display("Simulation finished.");
        $finish;
    end
endmodule