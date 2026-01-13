`timescale 1ns / 1ps

module gpio_tb;

    logic external_clock_r;
    logic reset_r; // Active-high reset.

    task initialize_dut();
        #0  external_clock_r    = '0;
            reset_r             = '0;
    endtask

    task reset_dut ();
        // Assume reset_r = '0;
        #5 reset_r = ~reset_r;
        #5 reset_r = ~reset_r;
    endtask

    initial
        begin
            #0  initialize_dut();
                reset_dut();

            #10;
            #20;
            #20 $stop;
        end

    always
        #10 external_clock_r = ~external_clock_r;

    gpio_top dut
    (
        // Wishbone Interface.
        .wb_clk_i(),
        .wb_rst_i(reset_r),
        
        .wb_cyc_i(),
        .wb_adr_i(),
        .wb_dat_i(),
        .wb_sel_i(),
        .wb_we_i(),	
        .wb_stb_i(),
        
        .wb_dat_o(),
        .wb_ack_o(),
        .wb_err_o(),
        .wb_inta_o(),

        // External Interface.
        .clk_pad_i (external_clock_r) // External clock.
    );

endmodule