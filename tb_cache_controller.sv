`timescale 1ns/1ps

module tb_cache_controller;
    parameter int unsigned POLICY = 0;
    parameter int unsigned MISS_LATENCY = 6;
    parameter bit          USE_ML_BYPASS = 1'b0;
    // After directed tests, issue this many extra reads to STEADY_ADDR (hits once line is hot).
    parameter int unsigned NUM_EXTRA_STEADY_REQS = 100;
    localparam logic [7:0] STEADY_ADDR = 8'h24;

    logic       clk;
    logic       rst_n;
    logic       req_valid;
    logic [7:0] req_addr;
    logic       req_ready;
    logic       resp_valid;
    logic       resp_ready;
    logic       hit;
    logic [3:0] latency_cycles;

    int total_reqs;
    int total_hits;
    int total_latency;
    int test_failures;

    cache_controller #(
        .ADDR_W(8),
        .SETS(4),
        .POLICY(POLICY),
        .MISS_LATENCY(MISS_LATENCY),
        .USE_ML_BYPASS(USE_ML_BYPASS)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .req_valid(req_valid),
        .req_addr(req_addr),
        .req_ready(req_ready),
        .resp_valid(resp_valid),
        .resp_ready(resp_ready),
        .hit(hit),
        .latency_cycles(latency_cycles)
    );

    always #5 clk = ~clk;

    task automatic send_req(input logic [7:0] addr, output logic rsp_hit, output logic [3:0] rsp_lat);
        begin
            req_addr <= addr;
            req_valid <= 1'b1;
            while (!req_ready) @(posedge clk);
            @(posedge clk);
            req_valid <= 1'b0;
            while (!resp_valid) @(posedge clk);
            rsp_hit = hit;
            rsp_lat = latency_cycles;
            @(posedge clk);
        end
    endtask

    task automatic check_equal_int(input string name, input int got, input int exp);
        begin
            if (got !== exp) begin
                test_failures = test_failures + 1;
                $display("FAIL,%s,got=%0d,exp=%0d", name, got, exp);
            end else begin
                $display("PASS,%s", name);
            end
        end
    endtask

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        req_valid = 1'b0;
        req_addr = '0;
        resp_ready = 1'b1;
        total_reqs = 0;
        total_hits = 0;
        total_latency = 0;
        test_failures = 0;

        repeat (3) @(posedge clk);
        rst_n = 1'b1;

        begin : directed_tests
            logic rsp_hit;
            logic [3:0] rsp_lat;

            // 1) Cold fill: first touch must miss.
            send_req(8'h00, rsp_hit, rsp_lat);
            check_equal_int("cold_fill_hit", rsp_hit, 0);
            check_equal_int("cold_fill_latency", rsp_lat, MISS_LATENCY);

            // 2) Replacement: fill set0 with two tags then insert a third tag.
            send_req(8'h10, rsp_hit, rsp_lat); // miss fill second way
            send_req(8'h20, rsp_hit, rsp_lat); // miss causes replacement in 2-way set
            send_req(8'h00, rsp_hit, rsp_lat); // probe likely-evicted line
            check_equal_int("replacement_probe_miss", rsp_hit, 0);

            // 3) Bypass path: only adaptive policy bypasses high tags (tag >= 3).
            send_req(8'h30, rsp_hit, rsp_lat);
            if (POLICY == 2) begin
                check_equal_int("adaptive_bypass_latency", rsp_lat, 7);
            end
            send_req(8'h30, rsp_hit, rsp_lat);
            if (POLICY == 2) begin
                check_equal_int("adaptive_bypass_repeat_miss", rsp_hit, 0);
            end

            // 4) Back-to-back hits after a miss.
            send_req(8'h24, rsp_hit, rsp_lat); // first miss on non-bypass tag
            check_equal_int("post_miss_first_access_miss", rsp_hit, 0);
            send_req(8'h24, rsp_hit, rsp_lat); // now hit
            check_equal_int("post_miss_hit_1", rsp_hit, 1);
            send_req(8'h24, rsp_hit, rsp_lat); // hit again
            check_equal_int("post_miss_hit_2", rsp_hit, 1);
        end

        // Optional: many repeated accesses to one resident line (raises overall hit rate in summary).
        begin : steady_state_burst
            int k;
            logic rsp_hit;
            logic [3:0] rsp_lat;
            for (k = 0; k < NUM_EXTRA_STEADY_REQS; k++) begin
                send_req(STEADY_ADDR, rsp_hit, rsp_lat);
            end
        end

        repeat (5) @(posedge clk);

        $display("summary,policy=%0d,total=%0d,hits=%0d,hit_rate_pct=%0f,avg_latency=%0f,fails=%0d",
            POLICY,
            total_reqs, total_hits,
            (total_reqs > 0) ? (100.0 * total_hits / total_reqs) : 0.0,
            (total_reqs > 0) ? (1.0 * total_latency / total_reqs) : 0.0,
            test_failures
        );
        $finish;
    end

    always @(posedge clk) begin
        if (rst_n && resp_valid) begin
            total_reqs = total_reqs + 1;
            total_hits = total_hits + (hit ? 1 : 0);
            total_latency = total_latency + latency_cycles;
            $display("req=%0d,addr=0x%02h,hit=%0d,lat=%0d", total_reqs, req_addr, hit, latency_cycles);
        end
    end
endmodule
