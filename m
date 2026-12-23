Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B280606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SpXgahH/;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Pxl2z80H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=osv3XhvdfXdERR0RmeG+y5ih3ORaNuAT8YyuH5P8s0Y=; b=SpXgahH/Ng/KL9
	9tOM7YfX+Lhv+hA0QZoHINvGdT6qa28LIgc1P0i5Gbzo8uRlQsv02vWQfaaygNeOtX/C/FEImC/xy
	kOY75Sr7kqfhT3htCzjKpEgsMTACb2ql+LkADokceF4AaXrFXxVw745Ajac4wVZtEYF8NtVm/8Wfc
	JEdG0IWm4UHBJCIbRY9IMGFuY/TV7xQtfH5aPMY37L+PwouOZghnXgua+X1AQCRJY7EJ9TtavqZBf
	s24OGptjF9K/CKfghxY2YFYzgha+O3wz/M6E/aMEt8oKTOjEIybnMGf07vCwm6xstxCTFnUfavDR1
	7eAoXNJaHnNSMRxMyBcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMlT-0000000DZg9-0uF6;
	Wed, 23 Dec 2026 13:52:23 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMlP-0000000DZfN-1Hy8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:52:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798033937; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=osv3XhvdfXdERR0RmeG+y5ih3ORaNuAT8YyuH5P8s0Y=;
	b=Pxl2z80HLYvi6P8fvUOUq7h6RzZBIWmO45ahO8X+BdJ0uvho5nIGxxuLx8gCVSIEm7C/xdFubqyuqqsYBsGUovYdP/FeQfcMYrHYCk5xwHN35qWUAle+QovbN4jbA/xTXMK/1OPN1QRryni1lnVDTmzykX040OnUlyNrpghOouM=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIHOZFi_1798033924;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIHOZFi_1798033924 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 21:52:16 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf: nvidia: Fix sparse and unavailable C2C GPU filters
Date: Wed, 23 Dec 2026 21:52:04 +0800
Message-ID: <20261223135204.3238104-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
References: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_055220_285244_B0E4B96E 
X-CRM114-Status: GOOD (  14.04  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The C2C driver stores GPU instance masks in peer_insts[] by physical GPU
index, matching the documented gpu_mask ABI. However, filter_default and
the read-side iteration use nr_peer as both a count and an index bound.

If GPU0 is absent and GPU1 is enabled, peer_insts[1] is populated while
nr_peer is 1. The default mask and iteration are therefore limited to
peer 0, so default and explicit GPU1 reads return zero even though the
hardware counters are enabled.

The same fallback also applies whenever an explicit mask has no enabled
intersection. A request for an absent GPU can consequently select the
default peers and report their counts instead of returning no count.

Keep peer_insts indexed by physical GPU slot. Build filter_default from
the enabled slots and iterate the full peer bitmap. Keep nr_peer as the
actual peer count for sysfs reporting.

Use the low 32 bits of config1 when deciding whether to apply the
default. Apply filter_default only when those bits are zero or the PMU is
not connected to GPUs, preserving the existing CPU and CXLMEM behavior.
For GPU PMUs, a nonzero low 32-bit request with no enabled intersection
now selects no peers and returns zero. Bits 32-63 of config1 remain
ignored, and partially valid requests continue to select their enabled
subset.

Direct production-function KUnit covers GPU0-only, GPU1-only, both GPUs,
default and valid masks, absent and reserved bits, high 32 bits, partial
masks, CPU and NVDLINK controls, with 19/19 tests passing. Real
perf_event_open leader/sibling tests using a registered mock PMU show
the index-only change returning {0x1234, 0x1234, 0x1234} for a default
leader, an absent-GPU0 sibling and a valid-GPU1 sibling, while the fixed
code returns {0x1234, 0, 0x1234}. A group with an absent-GPU0 leader
and a valid sibling returns {0, 0x1234}. All events are released,
used_ctrs is empty and no MMIO faults are observed.

Qoder, an AI coding assistant, helped analyze the issues and ABI
alternatives, develop the fix and direct and perf-core tests, and draft
this description.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---

v1 -> v2:
- Preserve physical GPU peer indices and return zero for unavailable GPU filters.
- Preserve high-bit, partial-mask, CPU and NVDLINK behavior.
- Add direct KUnit and real perf_event_open group validation.
 drivers/perf/nvidia_t410_c2c_pmu.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 8130dac67154..5174b98156a2 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -169,11 +169,13 @@ static inline u32 get_event_type(struct perf_event *event)
 
 static inline u32 get_filter_mask(struct perf_event *event)
 {
-	u32 filter;
+	u32 filter, request;
 	struct nv_c2c_pmu *c2c_pmu = to_c2c_pmu(event->pmu);
 
-	filter = ((u32)event->attr.config1) & c2c_pmu->filter_default;
-	if (filter == 0)
+	request = (u32)event->attr.config1;
+	filter = request & c2c_pmu->filter_default;
+	if (filter == 0 &&
+	    (request == 0 || c2c_pmu->peer_type != C2C_PEER_TYPE_GPU))
 		filter = c2c_pmu->filter_default;
 
 	return filter;
@@ -342,12 +344,12 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
 	u64 val = 0;
 
 	filter_mask = get_filter_mask(event);
-	bitmap_from_arr32(filter_bitmap, &filter_mask, c2c_pmu->nr_peer);
+	bitmap_from_arr32(filter_bitmap, &filter_mask, C2C_NR_PEER_MAX);
 
 	ctr_id = event->hw.config;
 	ctr_offset = nv_c2c_ctr_offset[ctr_id];
 
-	for_each_set_bit(filter_idx, filter_bitmap, c2c_pmu->nr_peer) {
+	for_each_set_bit(filter_idx, filter_bitmap, C2C_NR_PEER_MAX) {
 		inst_mask = c2c_pmu->peer_insts[filter_idx];
 		for_each_set_bit(inst_idx, inst_mask, c2c_pmu->data->nr_inst) {
 			nv_c2c_pmu_check_status(c2c_pmu, inst_idx);
@@ -831,6 +833,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		bitmap_from_arr32(c2c_pmu->peer_insts[0], &cpu_en, data->nr_inst);
 
 		c2c_pmu->nr_peer = 1;
+		c2c_pmu->filter_default = BIT(0);
 		c2c_pmu->attr_groups = nv_c2c_pmu_cpu_attr_groups;
 	} else {
 		u32 i;
@@ -850,6 +853,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 						data->nr_inst);
 
 				c2c_pmu->nr_peer++;
+				c2c_pmu->filter_default |= BIT(i);
 			}
 		}
 
@@ -862,8 +866,6 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		c2c_pmu->attr_groups = nv_c2c_pmu_gpu_attr_groups;
 	}
 
-	c2c_pmu->filter_default = (1 << c2c_pmu->nr_peer) - 1;
-
 	return 0;
 }
 
-- 
2.47.3


