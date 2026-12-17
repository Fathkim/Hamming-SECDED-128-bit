
module hamming_encoder (
    input              clk,
    input              rst_n,
    input      [127:0] data_in,
    output reg [136:0] codeword
);

    integer pos;
    integer data_idx;
    integer p;
    reg parity;

    reg [136:0] encoded_data;

    always @(*) begin
        encoded_data = 137'b0;
        data_idx = 0;

        // Memasukkan 128 bit data ke posisi non-parity
        for (pos = 1; pos <= 136; pos = pos + 1) begin
            if ((pos & (pos - 1)) != 0) begin
                encoded_data[pos - 1] = data_in[data_idx];
                data_idx = data_idx + 1;
            end
        end

        // Menghitung 8 bit Hamming parity (even parity)
        for (p = 0; p < 8; p = p + 1) begin
            parity = 1'b0;

            for (pos = 1; pos <= 136; pos = pos + 1) begin
                if ((pos & (1 << p)) != 0)
                    parity = parity ^ encoded_data[pos - 1];
            end

            encoded_data[(1 << p) - 1] = parity;
        end

        // Overall parity untuk SECDED
        encoded_data[136] = ^encoded_data[135:0];
    end

    // Register output dengan clock dan reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            codeword <= 137'b0;
        else
            codeword <= encoded_data;
    end

endmodule
