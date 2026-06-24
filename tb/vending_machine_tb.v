`timescale 1ns/1ps

module vending_machine_tb;

reg clk;
reg reset;
reg nickel;
reg dime;
reg quarter;

wire dispense;
wire change;
wire [2:0] state;

vending_machine dut (
    .clk(clk),
    .reset(reset),
    .nickel(nickel),
    .dime(dime),
    .quarter(quarter),
    .dispense(dispense),
    .change(change),
    .state(state)
);

always #5 clk = ~clk;

task insert_nickel;
begin
    nickel = 1;
    dime = 0;
    quarter = 0;
    #10;
    nickel = 0;
    #10;
end
endtask

task insert_dime;
begin
    nickel = 0;
    dime = 1;
    quarter = 0;
    #10;
    dime = 0;
    #10;
end
endtask

task insert_quarter;
begin
    nickel = 0;
    dime = 0;
    quarter = 1;
    #10;
    quarter = 0;
    #10;
end
endtask

initial begin
    $dumpfile("vending_machine.vcd");
    $dumpvars(0, vending_machine_tb);

    clk = 0;
    reset = 1;
    nickel = 0;
    dime = 0;
    quarter = 0;

    #12;
    reset = 0;

    // Test 1: quarter = exact payment
    insert_quarter();

    // Test 2: nickel + dime + dime = exact payment
    insert_nickel();
    insert_dime();
    insert_dime();

    // Test 3: dime + dime + nickel = exact payment
    insert_dime();
    insert_dime();
    insert_nickel();

    // Test 4: nickel x5 = exact payment
    insert_nickel();
    insert_nickel();
    insert_nickel();
    insert_nickel();
    insert_nickel();

    // Test 5: quarter + dime = overpay
    insert_quarter();
    insert_dime();

    // Test 6: dime + quarter = overpay
    insert_dime();
    insert_quarter();

    #50;
    $finish;
end

initial begin
    $monitor("Time=%0t | state=%b | N=%b D=%b Q=%b | dispense=%b change=%b",
             $time, state, nickel, dime, quarter, dispense, change);
end

endmodule