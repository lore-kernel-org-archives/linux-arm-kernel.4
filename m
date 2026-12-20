Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D287B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 04:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O5gI5Q7R;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wBMr1mUk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=104zZjKOxAPR5XI8PcUBkmFcX63TuB7yYA/X2aOHCjw=; b=O5gI5Q7RwZcpWp
	Drg0r14MbJKKfCDYWrjTOEH75Tn7LrLN6A2+6eNpR9Sc8d3PHbtdeZjFV0z3hmoxlfIDC4jmKdWO3
	FVR+AAmCGFUwyvr6J0XPuvfWuhece1qmOvOvNBN7qIG6E46LtHl/Pl4R1+W2+tSDu1AZ5qXxvMWLq
	hBXP0oSfJL5j4ISutLO0XklLEEB3vtfoPM5OKNBv77bbihhmWoIHYEqP/z5ut4FeBzf4zfox8ZGL9
	PB1VVVIZBD0Ai+21O50A61BdaQW3ImgVxux3K8tzAEW/wTl49aXrBKt39ii0+HHLjjLRxKPrTTb6n
	DEmvjLcJFn/qSxWL7oQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8YB-00000005hWt-1hUp;
	Sun, 20 Dec 2026 04:29:35 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8Y7-00000005hWR-2Jt8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 04:29:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797740967; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=104zZjKOxAPR5XI8PcUBkmFcX63TuB7yYA/X2aOHCjw=;
	b=wBMr1mUk6f1+1jYGbIC7U5cb7MyGfxWbo2JjjHqgGeaV9L7a3VakD2/5gyrffTmAP56zRPiKlvJfwdB0w03C76oES4ZS9WppxLrSBblE7+sxbwXD7BRloeE3cPmLslAVbMfzcHo3o73/i43XOK4JP/h7RHh241W2Bsg5oQv4wQw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHi7QFe_1797740957;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHi7QFe_1797740957 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 12:29:25 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 12:29:15 +0800
Message-ID: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
References: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_202932_426672_5E157EF2 
X-CRM114-Status: GOOD (  24.28  )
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcie_v2_pmu_event_filter() resolves an empty sibling filter through its
group leader. When the leader is closed, perf promotes surviving siblings
to singleton events. A later reschedule can therefore fall back to the
default root-port filter, although the sibling was previously programmed
with the inherited BDF.

Resolve and cache the effective filter in event->hw.config1 when event
initialization succeeds, after group validation and before hardware
assignment. Zero means uninitialized; every resolved filter is nonzero,
including the default root-port mask. Keep validation and filter callbacks
read-only, with no dynamic state allocation.

Only inherit through a leader on the same PMU. For a software leader, use
the event's own filter without reading the leader's hw state. When checking
resident events, read each event's initialized filter rather than its group
leader, since that leader may be a software event.

Pass the caller's hw_events to implementation validation. Group creation
uses a fake assignment context whose events pointer is NULL, so vendor
validation never reads live assignments in that context. The real add path
continues to use the live context under its existing lock. This avoids NULL
dereferences and use-after-free when events are added, removed and released
concurrently.

For software-led groups, compare the BDF filters of all same-PMU siblings
while the leader's context mutex is held. Otherwise conflicting siblings
could be accepted at perf_event_open() and fail only when scheduled.
Revalidate hardware groups during installation under that same mutex so
concurrent opens cannot both pass before either sibling is attached. Pure
software events do not add hardware resource constraints and skip this
additional validation.

Check every occupied logical counter when validating global filters rather
than only the first counter below the cycle index. Ampere validation
likewise uses the caller's assignment context and checks all counters. TGT
skips only its fake resource lookup; real add still validates live filter
slots.

Fixing every non-cycle event's filter during initialization preserves the
same value across stop/reset, restart, leader detachment and partial group
scheduling rollback, including survivors that have not yet been programmed.
Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the reproducers and state model, and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. A real perf-core mock-PMU reproducer showed the previous NULL
dereference and software-led conflicting opens. The fixed kernel rejected
the conflict during event initialization, preserved a legal software-led
group and completed 100000 concurrent open/close iterations without error.
A synchronized dual-opener test rejected the conflicting install, while a
software sibling in a hardware group remained valid. Direct
production-function KUnit passed 17/17 cases and the deterministic state
model passed 34/34 cases. KCSAN and target hardware validation were
not run. The chosen event-initialization semantics have not yet received
maintainer consensus.

Link: https://lore.kernel.org/linux-perf-users/20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v2:
- Use the caller's assignment context so fake event initialization never
  reads live event assignments, closing NULL/UAF and resource races.
- Check software-led siblings and revalidate hardware groups during install,
  closing sequential and concurrent open gaps while allowing software siblings.
- Scan all logical counters and skip only the fake TGT resource lookup.

 drivers/perf/arm_cspmu/ampere_cspmu.c | 22 ++++---
 drivers/perf/arm_cspmu/arm_cspmu.c    | 10 +++-
 drivers/perf/arm_cspmu/arm_cspmu.h    |  4 ++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 82 +++++++++++++++++++++++----
 include/linux/perf_event.h            |  3 +
 kernel/events/core.c                  |  4 ++
 6 files changed, 105 insertions(+), 20 deletions(-)

diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_cspmu/ampere_cspmu.c
index 23abeccc3150..455950f5e00d 100644
--- a/drivers/perf/arm_cspmu/ampere_cspmu.c
+++ b/drivers/perf/arm_cspmu/ampere_cspmu.c
@@ -167,6 +167,7 @@ static int ampere_cspmu_validate_configs(struct perf_event *event,
 }
 
 static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
+				       struct arm_cspmu_hw_events *hw_events,
 				       struct perf_event *new)
 {
 	struct perf_event *curr, *leader = new->group_leader;
@@ -177,17 +178,22 @@ static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
 	if (ret)
 		return ret;
 
-	/* We compare the global filter settings to the existing events */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
-
-	/* This is the first event, thus any configuration is fine */
-	if (idx == cspmu->cycle_counter_logical_idx)
+	/* Only the locked add path has live event assignments. */
+	if (!hw_events->events)
 		return 0;
 
-	curr = cspmu->hw_events.events[idx];
+	/* We compare the global filter settings to the existing events */
+	for_each_set_bit(idx, hw_events->used_ctrs, cspmu->num_logical_ctrs) {
+		if (idx == cspmu->cycle_counter_logical_idx)
+			continue;
 
-	return ampere_cspmu_validate_configs(curr, new);
+		curr = hw_events->events[idx];
+		ret = ampere_cspmu_validate_configs(curr, new);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
 }
 
 static char *ampere_cspmu_format_name(const struct arm_cspmu *cspmu,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..aa1778e9cb1a 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -636,7 +636,7 @@ static int arm_cspmu_get_event_idx(struct arm_cspmu_hw_events *hw_events,
 		return -EAGAIN;
 
 	if (cspmu->impl.ops.validate_event) {
-		ret = cspmu->impl.ops.validate_event(cspmu, event);
+		ret = cspmu->impl.ops.validate_event(cspmu, hw_events, event);
 		if (ret)
 			return ret;
 	}
@@ -730,6 +730,13 @@ static int arm_cspmu_event_init(struct perf_event *event)
 	if (!arm_cspmu_validate_group(event))
 		return -EINVAL;
 
+	if (cspmu->impl.ops.event_init) {
+		int ret = cspmu->impl.ops.event_init(event);
+
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * The logical counter id is tracked with hw_perf_event.extra_reg.idx.
 	 * The physical counter id is tracked with hw_perf_event.idx.
@@ -1294,6 +1301,7 @@ static int arm_cspmu_register_pmu(struct arm_cspmu *cspmu)
 		.pmu_enable	= arm_cspmu_enable,
 		.pmu_disable	= arm_cspmu_disable,
 		.event_init	= arm_cspmu_event_init,
+		.validate_group	= arm_cspmu_validate_group,
 		.add		= arm_cspmu_add,
 		.del		= arm_cspmu_del,
 		.start		= arm_cspmu_start,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..4ec3e27ba8e8 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -192,8 +192,12 @@ struct arm_cspmu_impl_ops {
 			      const struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
+	/* Implementation specific event initialization */
+	int (*event_init)(struct perf_event *event);
+
 	/* Implementation specific event validation */
 	int (*validate_event)(struct arm_cspmu *cspmu,
+			      struct arm_cspmu_hw_events *hw_events,
 			      struct perf_event *event);
 	/* Hide/show unsupported events */
 	umode_t (*event_attr_is_visible)(struct kobject *kobj,
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..0d949184818a 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -439,6 +439,11 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	const struct nv_cspmu_ctx *ctx =
 		to_nv_cspmu_ctx(to_arm_cspmu(event->pmu));
 
+	/* A resolved filter is always nonzero; zero means not initialized yet. */
+	filter = READ_ONCE(event->hw.config1);
+	if (filter)
+		return filter;
+
 	filter = event->attr.config1 & ctx->filter_mask;
 	if (filter != 0)
 		return filter;
@@ -446,7 +451,7 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	leader = event->group_leader;
 
 	/* Use leader's filter value if its BDF filtering is enabled. */
-	if (event != leader) {
+	if (event != leader && leader->pmu == event->pmu) {
 		lead_filter = pcie_v2_pmu_event_filter(leader);
 		lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
 		if (lead_bdf != 0)
@@ -457,7 +462,43 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	return ctx->filter_default_val;
 }
 
+static_assert(NV_PCIE_V2_FILTER_DEFAULT != 0);
+
+static int pcie_v2_pmu_event_init(struct perf_event *event)
+{
+	if (event->attr.config == ARM_CSPMU_EVT_CYCLES_DEFAULT)
+		return 0;
+
+	WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
+	return 0;
+}
+
+static int pcie_v2_pmu_validate_sw_group(struct arm_cspmu *cspmu,
+					 struct perf_event *event,
+					 u32 new_bdf)
+{
+	struct perf_event *sibling;
+
+	/* Group initialization holds the software leader's ctx->mutex. */
+	for_each_sibling_event(sibling, event->group_leader) {
+		u32 filter;
+
+		if (sibling->pmu != event->pmu ||
+		    cspmu->impl.ops.is_cycle_counter_event(sibling))
+			continue;
+
+		filter = pcie_v2_pmu_event_filter(sibling);
+		if (new_bdf != pcie_v2_pmu_bdf_val_en(filter)) {
+			dev_err(cspmu->dev, "only one BDF value is supported\n");
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
 static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
+				   struct arm_cspmu_hw_events *hw_events,
 				   struct perf_event *new_ev)
 {
 	/*
@@ -473,9 +514,15 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 		return 0;
 
 	new_leader = new_ev->group_leader;
-
 	new_filter = pcie_v2_pmu_event_filter(new_ev);
-	new_lead_filter = pcie_v2_pmu_event_filter(new_leader);
+	if (new_leader->pmu == new_ev->pmu) {
+		new_lead_filter = pcie_v2_pmu_event_filter(new_leader);
+	} else if (is_software_event(new_leader)) {
+		/* Software leaders carry no PCIe filter; use the event's own value. */
+		new_lead_filter = new_filter;
+	} else {
+		return -EINVAL;
+	}
 
 	new_bdf = pcie_v2_pmu_bdf_val_en(new_filter);
 	new_lead_bdf = pcie_v2_pmu_bdf_val_en(new_lead_filter);
@@ -494,17 +541,27 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 		return -EINVAL;
 	}
 
+	if (!hw_events->events) {
+		if (is_software_event(new_leader))
+			return pcie_v2_pmu_validate_sw_group(cspmu, new_ev,
+							     new_bdf);
+		return 0;
+	}
+
 	/* Compare BDF filter on existing events. */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
+	for_each_set_bit(idx, hw_events->used_ctrs, cspmu->num_logical_ctrs) {
+		struct perf_event *existing_event;
+		u32 existing_filter, existing_bdf;
 
-	if (idx != cspmu->cycle_counter_logical_idx) {
-		struct perf_event *leader = cspmu->hw_events.events[idx]->group_leader;
+		if (idx == cspmu->cycle_counter_logical_idx)
+			continue;
 
-		const u32 lead_filter = pcie_v2_pmu_event_filter(leader);
-		const u32 lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
+		existing_event = hw_events->events[idx];
+		/* The existing event's group leader may be a software event. */
+		existing_filter = pcie_v2_pmu_event_filter(existing_event);
+		existing_bdf = pcie_v2_pmu_bdf_val_en(existing_filter);
 
-		if (new_lead_bdf != lead_bdf) {
+		if (new_lead_bdf != existing_bdf) {
 			dev_err(cspmu->dev, "only one BDF value is supported\n");
 			return -EINVAL;
 		}
@@ -640,12 +697,13 @@ static u64 pcie_tgt_pmu_dst_addr_mask(const struct perf_event *event)
 }
 
 static int pcie_tgt_pmu_validate_event(struct arm_cspmu *cspmu,
+				   struct arm_cspmu_hw_events *hw_events,
 				   struct perf_event *new_ev)
 {
 	u64 base, mask;
 	int idx;
 
-	if (!pcie_tgt_pmu_addr_en(new_ev))
+	if (!pcie_tgt_pmu_addr_en(new_ev) || !hw_events->events)
 		return 0;
 
 	/* Make sure there is a slot available for the address filter. */
@@ -911,6 +969,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.get_filter2 = nv_cspmu_event_filter2,
 	  },
 	  .ops = {
+		.event_init = pcie_v2_pmu_event_init,
 		.validate_event = pcie_v2_pmu_validate_event,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
@@ -1028,6 +1087,7 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 	cspmu->impl.ctx = ctx;
 
 	/* NVIDIA specific callbacks. */
+	SET_OP(event_init, impl_ops, match, NULL);
 	SET_OP(validate_event, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index aa8ce4f29bc8..577c141efe40 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -384,6 +384,9 @@ struct pmu {
 	 */
 	int (*event_init)		(struct perf_event *event);
 
+	/* Optional additional group validation under ctx::mutex at install time. */
+	bool (*validate_group)(struct perf_event *event);
+
 	/*
 	 * Notification that the event was mapped or unmapped.  Called
 	 * in the context of the mapping task.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..b59fffbe9176 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14388,6 +14388,10 @@ SYSCALL_DEFINE5(perf_event_open,
 			    group_leader->pmu_ctx->pmu != pmu)
 				goto err_locked;
 		}
+
+		if (!is_software_event(event) && pmu->validate_group &&
+		    !pmu->validate_group(event))
+			goto err_locked;
 	}
 
 	/*
-- 
2.47.3


