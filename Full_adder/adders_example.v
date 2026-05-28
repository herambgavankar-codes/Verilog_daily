========================
1. HALF ADDER
========================

// a) Dataflow Level
module full_adder_dataflow (S, C_out, A, B,C_in);
    input A, B,C_in;
    output S, C_out;

    assign S = A ^ B^C_in;
    assign C_out =(A & B) | (C_in & (A ^ B));
endmodule


//b)behavioral level
module full_adder_behavioral (S, C_out, A, B,C_in);
    input A, B,C_in;
    output reg S, C_out;

    always @(*) begin
        S = A ^ B^C_in;
        C_out =(A & B) | (C_in & (A ^ B));
    end 
endmodule

//c) Gate Level
module full_adder_structural (S, C_out, A, B,C_in);
    input A, B,C_in;
    output S, C_out;

    wire S1,C1,C2;

   //sum logic
    xor(S1,A,B);
    xor(S,S1,C_in);

    //carry logic
    and(C1,A,B);
    and(C2,A,C_in);
    and(C3,B,C_in);
    or(C_out,C1,C2,C3);
    // S = A XOR B XOR C_in

endmodule

//transistor level
module full_adder_transistor (
    output S, C_out,
    input A, B, C_in
);

wire S1, C1, C2;

// Instantiate XOR gates
xor_gate xor1 (S1, A, B);
xor_gate xor2 (S, S1, C_in);

// Instantiate AND gates
and_gate and1 (C1, A, B);
and_gate and2 (C2, S1, C_in);

// OR gate for final carry
or_gate or1 (C_out, C1, C2);

endmodule

module or_gate (C,A,B
    
);
output C;
input A,B;
supply1 Vdd;
supply0 Vss;
wire n,p;
//pull up network
pmos(p,Vdd,A);
pmos(n,p,B);
//pull down network
nmos(n,VSS,A);
nmos(n,VSS,B);

//Inverter'
pmos(C,Vdd,n);
nmos(C,VSS,n);


    
endmodule