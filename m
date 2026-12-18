Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B8D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vlzfgKdP;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=u5iGhP0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aCvOj9rM06dwYmiFxdpso73NqReL4ZR0pgFcPlSpmL0=; b=vlzfgKdPCO4CrR+kAdbAe+6ZNV
	4uSmnmVlgnVzm3rymx4e2C557BtbVIj+n8YOcRI+jFE0g06FqwzjCyYoOPnCe/MVAZMlfMVaJdria
	oGtO5VGo9Vadv1WV1RD6mewQEDcUHuEXpoqpbkkxZ8xA8YYYvrAorrLdo/EMJVvYYfH9jKFHPY82n
	JQzqZM4KOeGQy0Aisf7wEQ5k48/5llKUmZ6Q4TSc7HLOGNeXYGTyhh5BJ7Hw9qIKiOWIiF9QCaeMq
	mNBs/4cTuISZidjYDfyAqnzQXEWiW2Uh3doFdv8vNFPQ3XmZ2NY4DAhqvwCQHxNikWjIdc+DyYLSr
	xMKy5gGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8o-00000001HSX-1EJD;
	Fri, 18 Dec 2026 06:08:30 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8j-00000001HPM-0Jfz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:08:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574103; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=aCvOj9rM06dwYmiFxdpso73NqReL4ZR0pgFcPlSpmL0=;
	b=u5iGhP0nItV4XFUePDe6c8pPcMYkASCcIMLXUursPhi7qAW5NsqGaXR+8JQ5hKkRpg1tpzh4aPQMFaVFv9uHkSBZzKAdj/k1jVkeJqDNzg1QDi+RSpqjnqOTOl5K//UqGLwo4XT5EX3AJHuq1xpbGHlVl3crfNQsayBRN9D8HTg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdZKjZ_1797574100;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdZKjZ_1797574100 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Reserve TGT address filters at add
Date: Fri, 18 Dec 2026 14:08:17 +0800
Message-ID: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220825_415315_72223621 
X-CRM114-Status: GOOD (  22.64  )
X-Spam-Score: -17.6 (-----------------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGT address-filter slots are allocated by set_ev_filter(), which runs in
arm_cspmu_start(). The callback is void, so allocation failure only clears
PMEVFILT2R and returns; arm_cspmu_start() then enables the counter without
the requested address filter.

The existing validation does not preserve an address-filter reservation
across stop/start. Stopping an event releases its slot, allowing another
event to consume it before a later restart. Since set_ev_filter() cannot
return an error, that restart can enable the counter without the requested
address filter.

Add optional reserve/release filter callbacks to the arm_cspmu add/del
path without changing the existing filter callback signatures. Reserve a
TGT slot in the add path, where an error can still be returned, and keep it
until del. Store the slot in event->pmu_private so every start programs
the counter to use that reservation. Stop/start no longer change slot
refcounts, while del releases exactly the slot owned by the event. Other
backends leave the new callbacks NULL and retain their existing behavior.

Skip cycle-event reservation only when PMCFGR_CC selects the dedicated
cycle counter and the core dispatches to set_cc_filter(). Without a
dedicated cycle counter, cycle-type events use regular counters and
set_ev_filter(), so they reserve address slots like other regular events.
This keeps reservation and actual counter dispatch aligned without
changing the dedicated-cycle path.

Qoder, an AI coding assistant, helped analyze the failure sequence, develop
the fix and source-derived state model, and draft this description. The
model and build checks are not runtime or hardware validation.

Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054329.386807-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/arm_cspmu/arm_cspmu.c    | 13 +++-
 drivers/perf/arm_cspmu/arm_cspmu.h    |  5 ++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 96 +++++++++++++++------------
 3 files changed, 69 insertions(+), 45 deletions(-)

diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index 9f298ea1a974..cef2085f9cf6 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -938,7 +938,7 @@ static int arm_cspmu_add(struct perf_event *event, int flags)
 	struct arm_cspmu *cspmu = to_arm_cspmu(event->pmu);
 	struct arm_cspmu_hw_events *hw_events = &cspmu->hw_events;
 	struct hw_perf_event *hwc = &event->hw;
-	int idx;
+	int idx, ret;
 
 	if (WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(),
 					   &cspmu->associated_cpus)))
@@ -948,6 +948,14 @@ static int arm_cspmu_add(struct perf_event *event, int flags)
 	if (idx < 0)
 		return idx;
 
+	if (cspmu->impl.ops.reserve_ev_filter) {
+		ret = cspmu->impl.ops.reserve_ev_filter(cspmu, event);
+		if (ret) {
+			clear_bit(idx, hw_events->used_ctrs);
+			return ret;
+		}
+	}
+
 	hw_events->events[idx] = event;
 	hwc->idx = to_phys_idx(cspmu, idx);
 	hwc->extra_reg.idx = idx;
@@ -971,6 +979,9 @@ static void arm_cspmu_del(struct perf_event *event, int flags)
 
 	arm_cspmu_stop(event, PERF_EF_UPDATE);
 
+	if (cspmu->impl.ops.release_ev_filter)
+		cspmu->impl.ops.release_ev_filter(cspmu, event);
+
 	hw_events->events[idx] = NULL;
 
 	clear_bit(idx, hw_events->used_ctrs);
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 86b62c236a4b..68cb63998668 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -186,6 +186,11 @@ struct arm_cspmu_impl_ops {
 	bool (*is_cycle_counter_event)(const struct perf_event *event);
 	/* Decode event type/id from configs */
 	u64 (*event_type)(const struct perf_event *event);
+	/* Reserve/release filter resources while an event is added */
+	int (*reserve_ev_filter)(struct arm_cspmu *cspmu,
+				 struct perf_event *event);
+	void (*release_ev_filter)(struct arm_cspmu *cspmu,
+				  struct perf_event *event);
 	/* Set/reset event filters */
 	void (*set_cc_filter)(struct arm_cspmu *cspmu,
 			      const struct perf_event *event);
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index 30f94e80525b..4a51f2d71635 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -589,9 +589,8 @@ static struct pcie_tgt_data *pcie_tgt_get_data(struct arm_cspmu *cspmu)
 	return ctx->data;
 }
 
-/* Find an active matching filter or a free slot for allocation. */
-static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask,
-	bool is_reset)
+/* Find an allocated matching filter or a free slot for allocation. */
+static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask)
 {
 	int i;
 	struct pcie_tgt_data *data = pcie_tgt_get_data(cspmu);
@@ -603,9 +602,6 @@ static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask,
 			return i;
 	}
 
-	if (is_reset)
-		return -ENODEV;
-
 	for (i = 0; i < NV_PCIE_TGT_ADDR_COUNT; i++) {
 		if (data->addr_filter[i].refcount == 0)
 			return i;
@@ -660,7 +656,7 @@ static int pcie_tgt_pmu_validate_event(struct arm_cspmu *cspmu,
 	/* Make sure there is a slot available for the address filter. */
 	base = pcie_tgt_pmu_dst_addr_base(new_ev);
 	mask = pcie_tgt_pmu_dst_addr_mask(new_ev);
-	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
+	idx = pcie_tgt_find_addr_idx(cspmu, base, mask);
 	if (idx < 0)
 		return -EINVAL;
 
@@ -705,34 +701,55 @@ static void pcie_tgt_pmu_config_addr_filter(struct arm_cspmu *cspmu,
 	}
 }
 
+static bool pcie_tgt_pmu_is_cycle_counter_event(const struct perf_event *event);
+
+static int pcie_tgt_pmu_reserve_ev_filter(struct arm_cspmu *cspmu,
+					  struct perf_event *event)
+{
+	struct pcie_tgt_data *data;
+	u64 base, mask;
+	int idx;
+
+	/*
+	 * Match arm_cspmu_get_event_idx(): without a dedicated cycle counter,
+	 * cycle events use regular counters and need their own filter slot.
+	 */
+	if (!pcie_tgt_pmu_addr_en(event) ||
+	    ((cspmu->pmcfgr & PMCFGR_CC) &&
+	     pcie_tgt_pmu_is_cycle_counter_event(event)))
+		return 0;
+
+	base = pcie_tgt_pmu_dst_addr_base(event);
+	mask = pcie_tgt_pmu_dst_addr_mask(event);
+	idx = pcie_tgt_find_addr_idx(cspmu, base, mask);
+	if (idx < 0)
+		return -EBUSY;
+
+	/* Keep the slot across stop/start until the event is deleted. */
+	pcie_tgt_pmu_config_addr_filter(cspmu, true, base, mask, idx);
+	data = pcie_tgt_get_data(cspmu);
+	event->pmu_private = &data->addr_filter[idx];
+
+	return 0;
+}
+
 static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 				const struct perf_event *event)
 {
+	struct pcie_tgt_addr_filter *filter;
 	bool addr_filter_en;
 	int idx;
 	u32 filter2_val, filter2_offset, port_filter;
-	u64 base, mask;
 
 	filter2_val = 0;
 	filter2_offset = PMEVFILT2R + (4 * event->hw.idx);
 
 	addr_filter_en = pcie_tgt_pmu_addr_en(event);
 	if (addr_filter_en) {
-		base = pcie_tgt_pmu_dst_addr_base(event);
-		mask = pcie_tgt_pmu_dst_addr_mask(event);
-		idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
-
-		if (idx < 0) {
-			dev_err(cspmu->dev,
-				"Unable to find a slot for address filtering\n");
-			writel(0, cspmu->base0 + filter2_offset);
-			return;
-		}
+		filter = event->pmu_private;
+		idx = filter - pcie_tgt_get_data(cspmu)->addr_filter;
 
-		/* Configure address range filter registers.*/
-		pcie_tgt_pmu_config_addr_filter(cspmu, true, base, mask, idx);
-
-		/* Config the counter to use the selected address filter slot. */
+		/* Config the counter to use the reserved address filter slot. */
 		filter2_val |= FIELD_PREP(NV_PCIE_TGT_FILTER2_ADDR, 1U << idx);
 	}
 
@@ -747,32 +764,20 @@ static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 	writel(filter2_val, cspmu->base0 + filter2_offset);
 }
 
-static void pcie_tgt_pmu_reset_ev_filter(struct arm_cspmu *cspmu,
-				     const struct perf_event *event)
+static void pcie_tgt_pmu_release_ev_filter(struct arm_cspmu *cspmu,
+					   struct perf_event *event)
 {
-	bool addr_filter_en;
-	u64 base, mask;
+	struct pcie_tgt_addr_filter *filter = event->pmu_private;
 	int idx;
 
-	/* Cycle events never allocate an address-filter slot. */
-	if (event->hw.extra_reg.idx == cspmu->cycle_counter_logical_idx)
+	if (!filter)
 		return;
 
-	addr_filter_en = pcie_tgt_pmu_addr_en(event);
-	if (!addr_filter_en)
-		return;
-
-	base = pcie_tgt_pmu_dst_addr_base(event);
-	mask = pcie_tgt_pmu_dst_addr_mask(event);
-	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, true);
-
-	if (idx < 0) {
-		dev_err(cspmu->dev,
-			"Unable to find the address filter slot to reset\n");
-		return;
-	}
-
-	pcie_tgt_pmu_config_addr_filter(cspmu, false, base, mask, idx);
+	idx = filter - pcie_tgt_get_data(cspmu)->addr_filter;
+	pcie_tgt_pmu_config_addr_filter(cspmu, false,
+					pcie_tgt_pmu_dst_addr_base(event),
+					pcie_tgt_pmu_dst_addr_mask(event), idx);
+	event->pmu_private = NULL;
 }
 
 static u64 pcie_tgt_pmu_event_type(const struct perf_event *event)
@@ -946,8 +951,9 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.is_cycle_counter_event = pcie_tgt_pmu_is_cycle_counter_event,
 		.event_type = pcie_tgt_pmu_event_type,
 		.validate_event = pcie_tgt_pmu_validate_event,
+		.reserve_ev_filter = pcie_tgt_pmu_reserve_ev_filter,
+		.release_ev_filter = pcie_tgt_pmu_release_ev_filter,
 		.set_ev_filter = pcie_tgt_pmu_set_ev_filter,
-		.reset_ev_filter = pcie_tgt_pmu_reset_ev_filter,
 	  }
 	},
 	{
@@ -1042,6 +1048,8 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 
 	/* NVIDIA specific callbacks. */
 	SET_OP(validate_event, impl_ops, match, NULL);
+	SET_OP(reserve_ev_filter, impl_ops, match, NULL);
+	SET_OP(release_ev_filter, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
 	SET_OP(set_cc_filter, impl_ops, match, nv_cspmu_set_cc_filter);

base-commit: b8731c759b89665d91a50a3687d316638c7551ce
-- 
2.47.3


