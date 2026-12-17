
`timescale 1ns/1ps

module tb_encoder;

    reg clk;
    reg rst_n;
    reg [127:0] data_in;

    wire [136:0] codeword;

    reg [136:0] received_codeword;

    wire [127:0] data_out;
    wire single_error;
    wire double_error;

    integer test_count;

    // Encoder
    hamming_encoder encoder (
        .clk(clk),
        .rst_n(rst_n),
        .data_in(data_in),
        .codeword(codeword)
    );

    // Decoder
    hamming_decoder decoder (
        .clk(clk),
        .rst_n(rst_n),
        .codeword(received_codeword),
        .data_out(data_out),
        .single_error(single_error),
        .double_error(double_error)
    );

    // Clock 10 ns
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("hamming_secded.vcd");
        $dumpvars(0, tb_encoder);

        test_count = 0;
        rst_n = 1'b0;
        data_in = 128'b0;
        received_codeword = 137'b0;

        // Reset
        repeat (2) @(posedge clk);
        #1;

        if (data_out == 128'b0)
            $display("PASS: Reset berhasil");
        else
            $display("FAIL: Reset gagal");

        rst_n = 1'b1;

        // Data pengujian
        data_in = 128'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA;

        // Tunggu encoder menghasilkan codeword
        @(posedge clk);
        #1;

        // Test 1: Tanpa error
        received_codeword = codeword;

        @(posedge clk);
        #1;

        if ((data_out === data_in) &&
            (single_error == 1'b0) &&
            (double_error == 1'b0)) begin
            $display("PASS: Data normal");
            test_count = test_count + 1;
        end
        else
            $display("FAIL: Data normal");

        // Test 2: Single-bit error
        received_codeword = codeword ^ (137'b1 << 10);

        @(posedge clk);
        #1;

        if ((data_out === data_in) &&
            (single_error == 1'b1) &&
            (double_error == 1'b0)) begin
            $display("PASS: Single-bit error berhasil dikoreksi");
            test_count = test_count + 1;
        end
        else
            $display("FAIL: Single-bit error");

        // Test 3: Double-bit error
        received_codeword = codeword ^
                            (137'b1 << 10) ^
                            (137'b1 << 11);

        @(posedge clk);
        #1;

        if (double_error == 1'b1) begin
            $display("PASS: Double-bit error terdeteksi");
            test_count = test_count + 1;
        end
        else
            $display("FAIL: Double-bit error");

        $display("Total test berhasil: %0d dari 3", test_count);
        $display("Simulasi selesai");

        $finish;
    end

endmodule
