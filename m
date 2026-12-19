Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8838A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 16:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fHKITil6;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IYCCbFRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RTKUUvZqfCdwjOnxHk4P+Es03g//jQeDYPlh6Qbk/mU=; b=fHKITil6bzrRn4HaExEVyEFK5o
	s/HLRY9N3NcvQxL2On+r3qt1a4nQ7i0azB8zarxHx7ikAdBhRA6QOvY3/YVmQ1Q/P1+LkjbWyGR+p
	ix7LFj64mqg79XjeUsOhWBW9bxNtnk+SwcWbt9XbSwQ4tOLdP2GXxLtON+8LhEFZBYfMMBphvJ3lG
	Y3MOJdiI5usa+ErcT20dnvOPtFIO2EdVuhJhWBhOWlUEOhuD13E0LvrfkFeeb/sMirLdz5Qm4ceTx
	UlVLPEsGyJ0GHsYJpEAC6akrlEosb82mxubfCln2jikm4Lu82/tj3hcW8Lmm2hERhcOLcsDrZsHdO
	fgE3Fx1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexQG-000000058Rj-21bg;
	Sat, 19 Dec 2026 16:36:40 +0000
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexQC-000000058Qs-0C9B
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 16:36:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797698193; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RTKUUvZqfCdwjOnxHk4P+Es03g//jQeDYPlh6Qbk/mU=;
	b=IYCCbFRJwvpsuGrGBVLoP6FpL7VDlewbl9xbmFA56JcsW90jiZTeA6zwLpRWE9AgpzjPjH/fT4FoVo5/6XbgVaHm17fRoWBDPvte8ru43GMrP4LYur8m2fnLn5rLgO/+8gqcuNKuSc9rclIVrKhj9ULJzIDVwi0ePjcxEdmuYJ8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHh9fcZ_1797698177;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHh9fcZ_1797698177 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 00:36:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 00:36:15 +0800
Message-ID: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_083637_840901_4ED7962F 
X-CRM114-Status: GOOD (  15.91  )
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Cache the effective filter in event->hw.config1 when the regular
set_ev_filter path first programs the counter. Zero means that no value has
been programmed; every resolved filter is nonzero, including the default
root-port mask. Keep validation read-only and preserve the cache across
stop/reset, restart and leader detachment. Make the set_ev_filter callbacks
mutable to store the scalar; no dynamic state allocation is needed.

This intentionally fixes the filter at the first actual hardware
programming, not at successful group commit. If a later sibling fails,
rollback releases the counter but does not undo the cached scalar. A
survivor that was never programmed remains uncached and resolves to the
default after leader detachment. Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the state model and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. The deterministic state model passed 27/27 cases, and an isolated
QEMU KUnit/mock-MMIO module executing the production driver functions
passed 10/10 cases. The KUnit fixture does not execute perf-core group
scheduling. Actual perf-core group rollback and target hardware validation
were not run. The chosen first-programming semantics have not yet received
maintainer consensus.

Link: https://lore.kernel.org/all/20261216101117.3227408-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/arm_cspmu/ampere_cspmu.c |  2 +-
 drivers/perf/arm_cspmu/arm_cspmu.c    |  4 ++--
 drivers/perf/arm_cspmu/arm_cspmu.h    |  2 +-
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 21 +++++++++++++++++++--
 4 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_cspmu/ampere_cspmu.c
index 23abeccc3150..de2cb0c01d4a 100644
--- a/drivers/perf/arm_cspmu/ampere_cspmu.c
+++ b/drivers/perf/arm_cspmu/ampere_cspmu.c
@@ -142,7 +142,7 @@ static void ampere_cspmu_set_cc_filter(struct arm_cspmu *cspmu,
 }
 
 static void ampere_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				       const struct perf_event *event)
+				       struct perf_event *event)
 {
 	u32 threshold, rank, bank;
 
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..15eee5c50cf0 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -66,7 +66,7 @@ static unsigned long arm_cspmu_cpuhp_state;
 static DEFINE_MUTEX(arm_cspmu_lock);
 
 static void arm_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				    const struct perf_event *event);
+				    struct perf_event *event);
 static void arm_cspmu_set_cc_filter(struct arm_cspmu *cspmu,
 				    const struct perf_event *event);
 
@@ -855,7 +855,7 @@ static inline void arm_cspmu_set_event(struct arm_cspmu *cspmu,
 }
 
 static void arm_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				    const struct perf_event *event)
+				    struct perf_event *event)
 {
 	u64 filter = arm_cspmu_filter(event);
 	u64 filter2 = arm_cspmu_filter2(event);
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..3d6993ab0c5d 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -189,7 +189,7 @@ struct arm_cspmu_impl_ops {
 	void (*set_cc_filter)(struct arm_cspmu *cspmu,
 			      const struct perf_event *event);
 	void (*set_ev_filter)(struct arm_cspmu *cspmu,
-			      const struct perf_event *event);
+			      struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
 	/* Implementation specific event validation */
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..a17c62d21766 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -358,7 +358,7 @@ static u32 nv_cspmu_event_filter2(const struct perf_event *event)
 }
 
 static void nv_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				   const struct perf_event *event)
+				   struct perf_event *event)
 {
 	u32 filter, offset;
 	const struct nv_cspmu_ctx *ctx =
@@ -439,6 +439,11 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	const struct nv_cspmu_ctx *ctx =
 		to_nv_cspmu_ctx(to_arm_cspmu(event->pmu));
 
+	/* A resolved filter is always nonzero; zero means not programmed yet. */
+	filter = READ_ONCE(event->hw.config1);
+	if (filter)
+		return filter;
+
 	filter = event->attr.config1 & ctx->filter_mask;
 	if (filter != 0)
 		return filter;
@@ -457,6 +462,17 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	return ctx->filter_default_val;
 }
 
+static_assert(NV_PCIE_V2_FILTER_DEFAULT != 0);
+
+static void pcie_v2_pmu_set_ev_filter(struct arm_cspmu *cspmu,
+				      struct perf_event *event)
+{
+	if (!READ_ONCE(event->hw.config1))
+		WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
+
+	nv_cspmu_set_ev_filter(cspmu, event);
+}
+
 static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 				   struct perf_event *new_ev)
 {
@@ -697,7 +713,7 @@ static void pcie_tgt_pmu_config_addr_filter(struct arm_cspmu *cspmu,
 }
 
 static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
-				const struct perf_event *event)
+				struct perf_event *event)
 {
 	bool addr_filter_en;
 	int idx;
@@ -912,6 +928,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	  },
 	  .ops = {
 		.validate_event = pcie_v2_pmu_validate_event,
+		.set_ev_filter = pcie_v2_pmu_set_ev_filter,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
 	},

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.47.3


