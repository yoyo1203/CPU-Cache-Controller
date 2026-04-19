`timescale 1ns/1ps

// Same directed sequence on multiple cache_controller instances; prints ranked hit rates in SV.
// Top module: tb_policy_compare

module policy_runner #(
    parameter int unsigned POLICY = 0,
    parameter bit          USE_ML_BYPASS = 1'b0,
    parameter int unsigned MISS_LATENCY = 6,
    parameter int unsigned NUM_EXTRA_STEADY_REQS = 100,
    parameter string       POLICY_NAME = "policy"
) (
    input  logic clk,
    input  logic rst_n,
    output logic o_done,
    output reg [31:0] o_hits,
    output reg [31:0] o_total,
    output reg [31:0] o_lat_sum,
    output reg [31:0] o_fails
);

    localparam logic [7:0] STEADY_ADDR = 8'h24;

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
                $display("FAIL,[%s] %s,got=%0d,exp=%0d", POLICY_NAME, name, got, exp);
            end else begin
                $display("PASS,[%s] %s", POLICY_NAME, name);
            end
        end
    endtask

    initial begin
        o_done = 1'b0;
        o_hits = 32'd0;
        o_total = 32'd0;
        o_lat_sum = 32'd0;
        o_fails = 32'd0;
        req_valid = 1'b0;
        req_addr = '0;
        resp_ready = 1'b1;
        total_reqs = 0;
        total_hits = 0;
        total_latency = 0;
        test_failures = 0;

        wait (rst_n === 1'b1);
        @(posedge clk);

        begin : directed_tests
            logic rsp_hit;
            logic [3:0] rsp_lat;

            send_req(8'h00, rsp_hit, rsp_lat);
            check_equal_int("cold_fill_hit", rsp_hit, 0);
            check_equal_int("cold_fill_latency", rsp_lat, MISS_LATENCY);

            send_req(8'h10, rsp_hit, rsp_lat);
            send_req(8'h20, rsp_hit, rsp_lat);
            send_req(8'h00, rsp_hit, rsp_lat);
            check_equal_int("replacement_probe_miss", rsp_hit, 0);

            send_req(8'h30, rsp_hit, rsp_lat);
            if (POLICY == 2) begin
                check_equal_int("adaptive_bypass_latency", rsp_lat, 7);
            end
            send_req(8'h30, rsp_hit, rsp_lat);
            if (POLICY == 2) begin
                check_equal_int("adaptive_bypass_repeat_miss", rsp_hit, 0);
            end

            send_req(8'h24, rsp_hit, rsp_lat);
            check_equal_int("post_miss_first_access_miss", rsp_hit, 0);
            send_req(8'h24, rsp_hit, rsp_lat);
            check_equal_int("post_miss_hit_1", rsp_hit, 1);
            send_req(8'h24, rsp_hit, rsp_lat);
            check_equal_int("post_miss_hit_2", rsp_hit, 1);
        end

        begin : steady_state_burst
            int k;
            logic rsp_hit;
            logic [3:0] rsp_lat;
            for (k = 0; k < NUM_EXTRA_STEADY_REQS; k++) begin
                send_req(STEADY_ADDR, rsp_hit, rsp_lat);
            end
        end

        repeat (5) @(posedge clk);

        o_hits = total_hits;
        o_total = total_reqs;
        o_lat_sum = total_latency;
        o_fails = test_failures;

        $display("summary,policy=%0d,name=%s,ml=%0d,total=%0d,hits=%0d,hit_rate_pct=%0f,avg_latency=%0f,fails=%0d",
            POLICY, POLICY_NAME, USE_ML_BYPASS,
            total_reqs, total_hits,
            (total_reqs > 0) ? (100.0 * total_hits / total_reqs) : 0.0,
            (total_reqs > 0) ? (1.0 * total_latency / total_reqs) : 0.0,
            test_failures);

        o_done = 1'b1;
    end

    always @(posedge clk) begin
        if (rst_n && resp_valid) begin
            total_reqs = total_reqs + 1;
            total_hits = total_hits + (hit ? 1 : 0);
            total_latency = total_latency + latency_cycles;
        end
    end
endmodule

module tb_policy_compare;

    localparam int N = 4;

    logic clk;
    logic rst_n;
    logic [N-1:0] done;
    integer hits [0:N-1];
    integer totals [0:N-1];
    integer lat_sums [0:N-1];
    integer fails [0:N-1];
    real hit_pct [0:N-1];
    real avg_lat [0:N-1];

    function automatic string policy_label(input int k);
        begin
            case (k)
                0: policy_label = "LRU";
                1: policy_label = "Pseudo-LRU";
                2: policy_label = "Adaptive";
                3: policy_label = "Adaptive+ML";
                default: policy_label = "?";
            endcase
        end
    endfunction

    // policy 0,1,2 heuristic; policy 3 = POLICY=2 + ML
    policy_runner #(
        .POLICY(0),
        .USE_ML_BYPASS(0),
        .POLICY_NAME("LRU")
    ) u0 (
        .clk(clk),
        .rst_n(rst_n),
        .o_done(done[0]),
        .o_hits(hits[0]),
        .o_total(totals[0]),
        .o_lat_sum(lat_sums[0]),
        .o_fails(fails[0])
    );

    policy_runner #(
        .POLICY(1),
        .USE_ML_BYPASS(0),
        .POLICY_NAME("Pseudo-LRU")
    ) u1 (
        .clk(clk),
        .rst_n(rst_n),
        .o_done(done[1]),
        .o_hits(hits[1]),
        .o_total(totals[1]),
        .o_lat_sum(lat_sums[1]),
        .o_fails(fails[1])
    );

    policy_runner #(
        .POLICY(2),
        .USE_ML_BYPASS(0),
        .POLICY_NAME("Adaptive")
    ) u2 (
        .clk(clk),
        .rst_n(rst_n),
        .o_done(done[2]),
        .o_hits(hits[2]),
        .o_total(totals[2]),
        .o_lat_sum(lat_sums[2]),
        .o_fails(fails[2])
    );

    policy_runner #(
        .POLICY(2),
        .USE_ML_BYPASS(1),
        .POLICY_NAME("Adaptive+ML")
    ) u3 (
        .clk(clk),
        .rst_n(rst_n),
        .o_done(done[3]),
        .o_hits(hits[3]),
        .o_total(totals[3]),
        .o_lat_sum(lat_sums[3]),
        .o_fails(fails[3])
    );

    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        repeat (3) @(posedge clk);
        rst_n = 1'b1;
    end

    function automatic int better_idx(input int ia, input int ib);
        reg res;
        begin
            if (hit_pct[ia] > hit_pct[ib]) res = 1;
            else if (hit_pct[ia] < hit_pct[ib]) res = 0;
            else if (avg_lat[ia] < avg_lat[ib]) res = 1;
            else if (avg_lat[ia] > avg_lat[ib]) res = 0;
            else res = (ia < ib);
            better_idx = res;
        end
    endfunction

    initial begin : compare_block
        integer order [0:N-1];
        integer i;
        integer j;
        integer tmp;
        integer best_hr;
        integer best_lat;
        integer rec;

        wait (done === {N{1'b1}});
        #1;

        for (i = 0; i < N; i = i + 1) begin
            hit_pct[i] = (totals[i] > 0) ? (100.0 * hits[i] / totals[i]) : 0.0;
            avg_lat[i] = (totals[i] > 0) ? (1.0 * lat_sums[i] / totals[i]) : 0.0;
        end

        for (i = 0; i < N; i = i + 1)
            order[i] = i;

        for (i = 0; i < N; i = i + 1) begin
            for (j = i + 1; j < N; j = j + 1) begin
                if (better_idx(order[j], order[i])) begin
                    tmp = order[i];
                    order[i] = order[j];
                    order[j] = tmp;
                end
            end
        end

        best_hr = 0;
        best_lat = 0;
        for (i = 1; i < N; i = i + 1) begin
            if (hit_pct[i] > hit_pct[best_hr])
                best_hr = i;
            if (avg_lat[i] < avg_lat[best_lat])
                best_lat = i;
        end

        rec = order[0];

        $display("");
        $display("=== compare_policies (in-SV): same stimulus, %0d configs ===", N);
        for (i = 0; i < N; i = i + 1) begin
            $display("  rank %0d: %s  hit_rate=%0f%%  avg_lat=%0f  fails=%0d",
                i + 1, policy_label(order[i]), hit_pct[order[i]], avg_lat[order[i]], fails[order[i]]);
        end
        $display("Best hit rate:    %s (%0f%%)", policy_label(best_hr), hit_pct[best_hr]);
        $display("Best avg latency: %s (%0f cycles)", policy_label(best_lat), avg_lat[best_lat]);
        $display("Recommended:      %s (hit_rate desc, then avg_lat asc, then index)", policy_label(rec));
        $display("");

        $finish;
    end
endmodule
