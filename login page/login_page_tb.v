`timescale 1ns/1ps

module login_system_tb;

    reg clk;
    reg reset;
    reg login;
    reg [15:0] entered_password;

    wire login_success;
    wire login_failed;

    // Instantiate Login System
    login_system uut (
        .clk(clk),
        .reset(reset),
        .login(login),
        .entered_password(entered_password),
        .login_success(login_success),
        .login_failed(login_failed)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        reset = 1;
        login = 0;
        entered_password = 16'd0;

        // Reset
        #10;
        reset = 0;

        // Correct password
        #10;
        entered_password = 16'd1234;
        login = 1;

        #10;
        login = 0;

        // Wrong password
        #10;
        entered_password = 16'd5678;
        login = 1;

        #10;
        login = 0;

        #10;
        $finish;
    end

    // Display output
    initial begin
        $monitor("Time=%0t | Password=%d | Login=%b | Success=%b | Failed=%b",
                 $time,
                 entered_password,
                 login,
                 login_success,
                 login_failed);
    end

endmodule
