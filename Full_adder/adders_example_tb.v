module tb_full_adder_dataflow;

reg A, B, C_in;
wire S, C_out;

// Instantiate the Full Adder module
full_adder_dataflow uut (S, C_out, A, B, C_in);

initial begin

    $display("Time\tA B C_in | S C_out");
    $monitor("%g\t%b %b %b | %b %b",
              $time, A, B, C_in, S, C_out);

    // Test cases
    A = 0; B = 0; C_in = 0; #10;
    A = 0; B = 0; C_in = 1; #10;
    A = 0; B = 1; C_in = 0; #10;
    A = 0; B = 1; C_in = 1; #10;
    A = 1; B = 0; C_in = 0; #10;
    A = 1; B = 0; C_in = 1; #10;
    A = 1; B = 1; C_in = 0; #10;
    A = 1; B = 1; C_in = 1; #10;

    $finish;

end

endmodule

///BEHAVIORAL TESTBENCH
module tb_full_adder_behavioral;

reg A, B, C_in;
wire S, C_out;

// Instantiate the Full Adder module
full_adder_behavioral uut (S, C_out, A, B, C_in);

initial begin

    $display("Time\tA B C_in | S C_out");
    $monitor("%g\t%b %b %b | %b %b",
              $time, A, B, C_in, S, C_out);

    // Test cases
    A = 0; B = 0; C_in = 0; #10;
    A = 0; B = 0; C_in = 1; #10;
    A = 0; B = 1; C_in = 0; #10;
    A = 0; B = 1; C_in = 1; #10;
    A = 1; B = 0; C_in = 0; #10;
    A = 1; B = 0; C_in = 1; #10;
    A = 1; B = 1; C_in = 0; #10;
    A = 1; B = 1; C_in = 1; #10;

    $finish;

end 

endmodule

//GATE LEVEL TESTBENCH
module tb_full_adder_gate;

reg A, B, C_in;
wire S, C_out;

// Instantiate the Full Adder module
full_adder_gate uut (S, C_out, A, B, C_in);

initial begin

    $display("Time\tA B C_in | S C_out");
    $monitor("%g\t%b %b %b | %b %b",
              $time, A, B, C_in, S, C_out);

    // Test cases
    A = 0; B = 0; C_in = 0; #10;
    A = 0; B = 0; C_in = 1; #10;
    A = 0; B = 1; C_in = 0; #10;
    A = 0; B = 1; C_in = 1; #10;
    A = 1; B = 0; C_in = 0; #10;
    A = 1; B = 0; C_in = 1; #10;
    A = 1; B = 1; C_in = 0; #10;
    A = 1; B = 1; C_in = 1; #10;

    $finish;

end

endmodule

//TRANSISTOR LEVEL TESTBENCH
module tb_full_adder_switch;

reg A, B, C_in;
wire S, C_out;

// Instantiate the Full Adder module
full_adder_switch uut (S, C_out, A, B, C_in);

initial begin

    $display("Time\tA B C_in | S C_out");
    $monitor("%g\t%b %b %b | %b %b",
              $time, A, B, C_in, S, C_out);

    // Test cases
    A = 0; B = 0; C_in = 0; #10;
    A = 0; B = 0; C_in = 1; #10;
    A = 0; B = 1; C_in = 0; #10;
    A = 0; B = 1; C_in = 1; #10;
    A = 1; B = 0; C_in = 0; #10;
    A = 1; B = 0; C_in = 1; #10;
    A = 1; B = 1; C_in = 0; #10;
    A = 1; B = 1; C_in = 1; #10;

    $finish;

end

endmodule