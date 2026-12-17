`timescale 1ns/1ps

/*
 * RISC-V Architecture and Verification
 * Day 2 - Basic Verification Flow
 * Experiment ID : RV_D2SK3_L1
 * Module        : PicoRV32 Testbench
 */

module tb;

    // Clock and reset signals
    reg clk = 0;
    reg resetn = 0;

    // Processor signals
    wire trap;
    wire mem_valid;
    wire mem_instr;
    wire [31:0] mem_addr;
    wire [31:0] mem_wdata;
    wire [3:0] mem_wstrb;
    wire [31:0] mem_rdata;

    // Memory declaration - 64 KB
    reg [31:0] memory [0:16383];

    // Clock generation
    always #5 clk = ~clk;

    // Reset generation
    initial begin
        repeat (10) @(negedge clk);
        resetn = 1;
    end

    // Load firmware into memory
    initial begin
        $readmemh("firmware32.hex", memory);
    end

    // PicoRV32 processor instantiation
    picorv32 #(
        .ENABLE_MUL(1),
        .ENABLE_DIV(1)
    ) uut (
        .clk(clk),
        .resetn(resetn),
        .trap(trap),
        .mem_valid(mem_valid),
        .mem_instr(mem_instr),
        .mem_ready(mem_valid),
        .mem_addr(mem_addr),
        .mem_wdata(mem_wdata),
        .mem_wstrb(mem_wstrb),
        .mem_rdata(mem_rdata),
        .irq(32'b0),
        .pcpi_wr(1'b0),
        .pcpi_rd(32'b0),
        .pcpi_wait(1'b0),
        .pcpi_ready(1'b0)
    );

    // Memory read operation
    assign mem_rdata = (mem_addr < 65536) ?
                       memory[mem_addr[15:2]] : 32'b0;

    // Memory write operation
    always @(posedge clk) begin
        if (resetn && mem_valid) begin

            if (mem_addr < 65536) begin

                if (mem_wstrb[0])
                    memory[mem_addr[15:2]][7:0]
                        <= mem_wdata[7:0];

                if (mem_wstrb[1])
                    memory[mem_addr[15:2]][15:8]
                        <= mem_wdata[15:8];

                if (mem_wstrb[2])
                    memory[mem_addr[15:2]][23:16]
                        <= mem_wdata[23:16];

                if (mem_wstrb[3])
                    memory[mem_addr[15:2]][31:24]
                        <= mem_wdata[31:24];

            end

            // Memory-mapped character output
            if (mem_addr == 32'h10000000 &&
                mem_wstrb[0])
                $write("%c", mem_wdata[7:0]);

        end
    end

    // Waveform generation
    initial begin
        $dumpfile("riscv.vcd");
        $dumpvars(0, tb);
    end

    // Monitor processor execution
    always @(posedge clk) begin
        if (resetn && trap) begin
            $display("Processor trap detected");
            $finish;
        end
    end

    // Simulation timeout
    initial begin
        #1000000;
        $display("Simulation timeout");
        $finish;
    end

endmodule
