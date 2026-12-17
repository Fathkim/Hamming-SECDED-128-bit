
module hamming_decoder (
    input clk,
    input rst_n,
    input [136:0] codeword,
    output reg [127:0] data_out,
    output reg single_error,
    output reg double_error
);

    integer pos;
    integer data_idx;
    integer p;

    reg [7:0] syndrome;
    reg overall_parity;

    reg [136:0] corrected_codeword;
    reg [127:0] decoded_data;

    always @(*) begin
        syndrome = 8'b0;
        overall_parity = ^codeword;
        corrected_codeword = codeword;

        // Menghitung syndrome
        for (p = 0; p < 8; p = p + 1) begin
            for (pos = 1; pos <= 136; pos = pos + 1) begin
                if ((pos & (1 << p)) != 0)
                    syndrome[p] = syndrome[p] ^ codeword[pos-1];
            end
        end

        // Koreksi single-bit error
        if ((syndrome != 0) && (overall_parity == 1'b1)) begin
            if (syndrome <= 136)
                corrected_codeword[syndrome-1] =
                    ~corrected_codeword[syndrome-1];
        end
        else if ((syndrome == 0) && (overall_parity == 1'b1)) begin
            corrected_codeword[136] = ~corrected_codeword[136];
        end

        // Mengambil kembali 128 bit data
        decoded_data = 128'b0;
        data_idx = 0;

        for (pos = 1; pos <= 136; pos = pos + 1) begin
            if ((pos & (pos - 1)) != 0) begin
                decoded_data[data_idx] = corrected_codeword[pos-1];
                data_idx = data_idx + 1;
            end
        end
    end

    // Register output
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out <= 128'b0;
            single_error <= 1'b0;
            double_error <= 1'b0;
        end
        else begin
            data_out <= decoded_data;

            single_error <=
                (overall_parity && (syndrome <= 136));

            double_error <=
                (!overall_parity && (syndrome != 0));
        end
    end

endmodule
