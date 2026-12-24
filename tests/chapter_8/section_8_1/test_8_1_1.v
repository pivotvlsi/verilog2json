primitive my_udp(out, a, b);
    output out;
    input a;
    input b;
    table
        0 0 : 0;
        0 1 : 1;
        1 0 : 1;
        1 1 : 0;
    endtable
endprimitive
