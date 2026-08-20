`timescale 1ns/1ps

module login_system (
    input  wire        clk,
    input  wire        reset,
    input  wire        login,
    input  wire [15:0] entered_password,

    output reg         login_success,
    output reg         login_failed
);

    // Stored password = 1234
    reg [15:0] stored_password;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stored_password <= 16'd1234;
            login_success   <= 1'b0;
            login_failed    <= 1'b0;
        end
        else begin
            // Clear previous status
            login_success <= 1'b0;
            login_failed  <= 1'b0;

            if (login) begin
                if (entered_password == stored_password) begin
                    login_success <= 1'b1;
                end
                else begin
                    login_failed <= 1'b1;
                end
            end
        end
    end

endmodule
