// Module for a Full Adder
module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);

    wire s1, c1, c2;

    // Instantiate two half_adders
    half_adder ha1 (.a(a), .b(b), .sum(s1), .carry(c1));
    half_adder ha2 (.a(s1), .b(cin), .sum(sum), .carry(c2));

    // Logic for carry out
    assign cout = c1 | c2;

endmodule
