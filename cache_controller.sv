module cache_controller #(
    parameter int unsigned ADDR_W = 8,
    parameter int unsigned SETS   = 4,
    parameter int unsigned POLICY = 0, // 0=LRU, 1=Pseudo-LRU, 2=Adaptive
    parameter int unsigned MISS_LATENCY = 6,
    parameter bit          USE_ML_BYPASS = 1'b0 // 1: use trained bypass (POLICY==2); 0: tag>=3 heuristic
) (
    input  logic                    clk,
    input  logic                    rst_n,
    input  logic                    req_valid,
    input  logic [ADDR_W-1:0]       req_addr,
    output logic                    req_ready,
    output logic                    resp_valid,
    input  logic                    resp_ready,
    output logic                    hit,
    output logic [3:0]              latency_cycles
);
    localparam int unsigned INDEX_W = $clog2(SETS);
    localparam int unsigned TAG_W   = ADDR_W - INDEX_W - 2; // 4-byte line

`include "bypass_ml_params.sv"

    logic [TAG_W-1:0] tag_way0 [SETS];
    logic [TAG_W-1:0] tag_way1 [SETS];
    logic             valid_way0 [SETS];
    logic             valid_way1 [SETS];
    logic             lru_bit    [SETS]; // 0->evict way0 next, 1->evict way1 next
    logic [1:0]       pressure   [SETS]; // simple per-set conflict pressure tracker
    logic [1:0]       reuse0     [SETS]; // per-way reuse score (adaptive policy)
    logic [1:0]       reuse1     [SETS];

    logic [INDEX_W-1:0] idx;
    logic [TAG_W-1:0]   tag;
    logic way0_hit, way1_hit;
    logic choose_way1;
    logic bypass_miss;
    logic [INDEX_W-1:0] pend_idx;
    logic [TAG_W-1:0]   pend_tag;
    logic               pend_choose_way1;
    logic               pend_bypass;
    logic [3:0]         miss_countdown;
    logic               busy;
    logic signed [31:0] ml_score;
    int i;

    always_comb begin
        idx = req_addr[INDEX_W+1:2];
        tag = req_addr[ADDR_W-1:INDEX_W+2];
        way0_hit = valid_way0[idx] && (tag_way0[idx] == tag);
        way1_hit = valid_way1[idx] && (tag_way1[idx] == tag);
        choose_way1 = lru_bit[idx];
        if (POLICY == 2 && pressure[idx] >= 2) begin
            // Adaptive mode preserves the hotter way when conflict pressure is high.
            if (reuse1[idx] < reuse0[idx]) begin
                choose_way1 = 1'b1;
            end else if (reuse0[idx] < reuse1[idx]) begin
                choose_way1 = 1'b0;
            end
        end
        // Offline-trained logistic bypass (integer dot product) or tag heuristic.
        ml_score = ML_BYPASS_BIAS;
        ml_score = ml_score + ML_BYPASS_W_TAG * $signed({1'b0, tag});
        ml_score = ml_score + ML_BYPASS_W_REUSE0 * $signed({2'b0, reuse0[idx]});
        ml_score = ml_score + ML_BYPASS_W_REUSE1 * $signed({2'b0, reuse1[idx]});
        ml_score = ml_score + ML_BYPASS_W_PRESSURE * $signed({2'b0, pressure[idx]});
        ml_score = ml_score + ML_BYPASS_W_SET_IDX * $signed({2'b0, idx});
        ml_score = ml_score + ML_BYPASS_W_LRU_BIT * $signed({31'b0, lru_bit[idx]});
        if (USE_ML_BYPASS) begin
            bypass_miss = (POLICY == 2) && (ml_score > 0);
        end else begin
            bypass_miss = (POLICY == 2) && (tag >= 4'd3);
        end
        req_ready = !busy && (!resp_valid || resp_ready);
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            resp_valid <= 1'b0;
            hit <= 1'b0;
            latency_cycles <= '0;
            busy <= 1'b0;
            miss_countdown <= '0;
            pend_idx <= '0;
            pend_tag <= '0;
            pend_choose_way1 <= 1'b0;
            pend_bypass <= 1'b0;
            for (i = 0; i < SETS; i++) begin
                valid_way0[i] <= 1'b0;
                valid_way1[i] <= 1'b0;
                tag_way0[i] <= '0;
                tag_way1[i] <= '0;
                lru_bit[i] <= 1'b0;
                pressure[i] <= '0;
                reuse0[i] <= '0;
                reuse1[i] <= '0;
            end
        end else begin
            if (resp_valid && resp_ready) begin
                resp_valid <= 1'b0;
            end

            if (busy) begin
                if (miss_countdown != 0) begin
                    miss_countdown <= miss_countdown - 1'b1;
                end else if (!resp_valid) begin
                    // Refill completes before miss response is emitted.
                    if (!pend_bypass) begin
                        if (!valid_way0[pend_idx]) begin
                            valid_way0[pend_idx] <= 1'b1;
                            tag_way0[pend_idx] <= pend_tag;
                            lru_bit[pend_idx] <= 1'b1;
                            reuse0[pend_idx] <= 2'd1;
                        end else if (!valid_way1[pend_idx]) begin
                            valid_way1[pend_idx] <= 1'b1;
                            tag_way1[pend_idx] <= pend_tag;
                            lru_bit[pend_idx] <= 1'b0;
                            reuse1[pend_idx] <= 2'd1;
                        end else begin
                            if (pend_choose_way1) begin
                                tag_way1[pend_idx] <= pend_tag;
                                reuse1[pend_idx] <= 2'd1;
                                if (reuse0[pend_idx] > 0) begin
                                    reuse0[pend_idx] <= reuse0[pend_idx] - 1'b1;
                                end
                            end else begin
                                tag_way0[pend_idx] <= pend_tag;
                                reuse0[pend_idx] <= 2'd1;
                                if (reuse1[pend_idx] > 0) begin
                                    reuse1[pend_idx] <= reuse1[pend_idx] - 1'b1;
                                end
                            end
                            if (POLICY == 1) begin
                                lru_bit[pend_idx] <= ~lru_bit[pend_idx];
                            end else begin
                                lru_bit[pend_idx] <= ~pend_choose_way1;
                            end
                        end
                    end
                    resp_valid <= 1'b1;
                    hit <= 1'b0;
                    latency_cycles <= pend_bypass ? 4'd7 : MISS_LATENCY[3:0];
                    busy <= 1'b0;
                    // Pressure only on true conflict or bypass (not cold fill of empty ways).
                    if (pend_bypass || (valid_way0[pend_idx] && valid_way1[pend_idx])) begin
                        if (pressure[pend_idx] < 3) begin
                            pressure[pend_idx] <= pressure[pend_idx] + 1'b1;
                        end
                    end
                end
            end else if (req_valid && req_ready) begin
                if (way0_hit || way1_hit) begin
                    resp_valid <= 1'b1;
                    hit <= 1'b1;
                    latency_cycles <= 4'd1;
                    if (POLICY == 0 || POLICY == 2) begin
                        lru_bit[idx] <= way0_hit ? 1'b1 : 1'b0;
                    end
                    if (way0_hit && reuse0[idx] < 3) begin
                        reuse0[idx] <= reuse0[idx] + 1'b1;
                    end
                    if (way1_hit && reuse1[idx] < 3) begin
                        reuse1[idx] <= reuse1[idx] + 1'b1;
                    end
                    if (pressure[idx] > 0) begin
                        pressure[idx] <= pressure[idx] - 1'b1;
                    end
                end else begin
                    pend_idx <= idx;
                    pend_tag <= tag;
                    pend_choose_way1 <= choose_way1;
                    pend_bypass <= bypass_miss;
                    miss_countdown <= MISS_LATENCY[3:0] - 1'b1;
                    busy <= 1'b1;
                end
            end
        end
    end

`ifndef SYNTHESIS
// Icarus-compatible assertion checks for request/response handshake safety.
logic [ADDR_W-1:0] req_addr_prev;
logic resp_valid_prev;
logic resp_ready_prev;
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        req_addr_prev <= '0;
        resp_valid_prev <= 1'b0;
        resp_ready_prev <= 1'b0;
    end else begin
        if (req_valid && !req_ready) begin
            assert (req_addr == req_addr_prev)
                else $error("req_addr changed while req_valid held under backpressure");
        end
        if (resp_valid_prev && !resp_ready_prev) begin
            assert (resp_valid)
                else $error("resp_valid dropped before resp_ready");
        end
        assert (req_ready == (!busy && (!resp_valid || resp_ready)))
            else $error("req_ready is inconsistent with internal busy/response state");
        if (busy) begin
            assert (!req_ready)
                else $error("request accepted while miss refill is in progress");
        end
        req_addr_prev <= req_addr;
        resp_valid_prev <= resp_valid;
        resp_ready_prev <= resp_ready;
    end
end
`endif


endmodule


