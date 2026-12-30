`timescale 1ns/1ps

module inverter_tb;

    reg A;
    wire Y;

    // Instantiate the inverter
    inverter uut (
        .A(A),
        .Y(Y)
    );

    initial begin

        // Generate waveform file
        $dumpfile("simulation/inverter.vcd");
        $dumpvars(0, inverter_tb);

        // Test case 1
        A = 0;
        #10;

        if (Y !== 1)
            $display("FAIL: A=0, Y=%b", Y);
        else
            $display("PASS: A=0, Y=%b", Y);

        // Test case 2
        A = 1;
        #10;

        if (Y !== 0)
            $display("FAIL: A=1, Y=%b", Y);
        else
            $display("PASS: A=1, Y=%b", Y);

        $display("Simulation completed.");

        $finish;

    end

endmodule
