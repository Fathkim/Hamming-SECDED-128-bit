
`timescale 1ns/1ps

module tb_decoder;

    reg clk;
    reg rst_n;
    reg [136:0] codeword;

    wire [127:0] data_out;
    wire single_error;
    wire double_error;

    integer passed;

    hamming_decoder uut (
        .clk(clk),
        .rst_n(rst_n),
        .codeword(codeword),
        .data_out(data_out),
        .single_error(single_error),
        .double_error(double_error)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    task check_result;
        input [127:0] expected_data;
        input expected_single;
        input expected_double;
        input [200*8-1:0] test_name;
    begin
        @(posedge clk);
        #1;

        if ((data_out === expected_data) &&
            (single_error === expected_single) &&
            (double_error === expected_double)) begin
            $display("PASS: %0s", test_name);
            passed = passed + 1;
        end
        else begin
            $display("FAIL: %0s", test_name);
            $display("single_error=%b, double_error=%b",
                     single_error, double_error);
        end
    end
    endtask

    initial begin
        $dumpfile("decoder.vcd");
        $dumpvars(0, tb_decoder);

        passed = 0;
        rst_n = 0;
        codeword = 137'b0;

        repeat (2) @(posedge clk);
        #1;
        rst_n = 1;

        // Test 1: Tidak ada error
        codeword = 137'h0;
        check_result(128'h0, 0, 0, "Data normal");

        // Test 2: Single-bit error pada data
        codeword = 137'b1 << 10;
        check_result(128'h0, 1, 0, "Single-bit error");

        // Test 3: Single-bit error pada overall parity
        codeword = 137'b1 << 136;
        check_result(128'h0, 1, 0, "Overall parity error");

        // Test 4: Double-bit error
        // Test 4: Double-bit error
        codeword = (137'b1 << 10) | (137'b1 << 11);

        @(posedge clk);
        #1;

        if (single_error == 0 && double_error == 1) begin
           $display("PASS: Double-bit error terdeteksi");
           passed = passed + 1;
        end 
        else begin
            $display("FAIL: Double-bit error tidak terdeteksi");
        end

        $display("Total PASS: %0d dari 4", passed);
        $finish;
    end

endmodule
