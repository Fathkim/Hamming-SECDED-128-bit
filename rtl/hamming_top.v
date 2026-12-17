module hamming_top (
    input clk,
    input rst_n,
    input [127:0] data_in,
    output [127:0] data_out,
    output single_error,
    output double_error
);

    wire [136:0] codeword;

    hamming_encoder encoder_inst (
        .clk(clk),
        .rst_n(rst_n),
        .data_in(data_in),
        .codeword(codeword)
    );

    hamming_decoder decoder_inst (
        .clk(clk),
        .rst_n(rst_n),
        .codeword(codeword),
        .data_out(data_out),
        .single_error(single_error),
        .double_error(double_error)
    );

endmodule
