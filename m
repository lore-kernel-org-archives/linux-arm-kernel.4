Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851F8606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q10AvoCD;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=f71Hu/mB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p4hKsW2kPp4E/WwAujvnuK8MAPlGdHlybeSl+eTxutk=; b=q10AvoCDSMPcHukmhIpGoKlRGq
	MkfpTyJssV8uExy5hooZSjUhAmjPZP4jLdeV0oI74XJy2tweZzQstntped7cDnovr6q0hiae9S82i
	YegV5UKOCFYsTtR8j1kGvFF2EbgptL+uTKxHgPzYWn3U16gQsPX2pW/RCsdGXd4swSq8s9TV7sG2q
	k5q4XfVGsLFGWSInmbcl1ayBhbchlCcDQSJVpOXuSNS2dwbxRZmBrFR8zCk9Ovc7CYiTzObbpfYeT
	0Eo7wwrGjdiYaoOVLvYsBSRcEuPrdMBZuNSIE8yFdP6IgAbkOzTvhNg7hWXKst/T6GTD2dCm8tS5j
	S8bSaLbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR81-00000001HBo-2736;
	Fri, 18 Dec 2026 06:07:41 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR7x-00000001H9y-2KGg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:07:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574053; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=p4hKsW2kPp4E/WwAujvnuK8MAPlGdHlybeSl+eTxutk=;
	b=f71Hu/mB/vYS73wvYhyfdybmD2U8fh3fhgGk9Tni+70zW2R+9VJHDzQl8U8uuwGDXKM+IpO7ecxMJbFP/L385JSKl2FHVpMew3g9XurUxEhPfPOylCSnauTH+Nfue8FQ93aVtugFrX655dcVtrWJyWOmcA5+s9oCT+i/VLP81ew=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHddnsQ_1797574041;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHddnsQ_1797574041 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:07:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf: nvidia: Preserve C2C counts after unstable reads
Date: Fri, 18 Dec 2026 14:07:19 +0800
Message-ID: <20261218060719.418501-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220738_113365_71E4AEA5 
X-CRM114-Status: GOOD (  13.43  )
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

read_reg64_hilohi() returns zero when the high-low-high sequence does
not stabilize. nv_c2c_pmu_event_update() treats that value as a valid
counter, stores it in prev_count and adds the unsigned delta from the
old value, which can permanently corrupt both states.

Return -EIO from the helper and pass the counter value through an output
parameter. Abort an aggregated read if any instance fails, and leave
prev_count and event->count unchanged on error. A later successful read
can then account from the last valid snapshot. The PMU disable path
still resets prev_count after the update attempt because the hardware
counters restart from zero, but it no longer adds a false delta.

Qoder, an AI coding assistant, helped analyze the state transitions,
develop this candidate, and draft the description. Build and source-model
checks are not runtime or hardware validation.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/linux-arm-kernel/20261218054236.385999-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/nvidia_t410_c2c_pmu.c | 33 +++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 1fc2adeb7195..601d65cb64ba 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -287,25 +287,25 @@ static int nv_c2c_pmu_event_init(struct perf_event *event)
 /*
  * Read 64-bit register as a pair of 32-bit registers using hi-lo-hi sequence.
  */
-static u64 read_reg64_hilohi(const void __iomem *addr, u32 max_poll_count)
+static int read_reg64_hilohi(const void __iomem *addr, u32 max_poll_count,
+			     u64 *val)
 {
 	u32 val_lo, val_hi;
-	u64 val;
 
 	/* Use high-low-high sequence to avoid tearing */
 	do {
 		if (max_poll_count-- == 0) {
 			pr_err("NV C2C PMU: timeout hi-low-high sequence\n");
-			return 0;
+			return -EIO;
 		}
 
 		val_hi = readl(addr + 4);
 		val_lo = readl(addr);
 	} while (val_hi != readl(addr + 4));
 
-	val = (((u64)val_hi << 32) | val_lo);
+	*val = (((u64)val_hi << 32) | val_lo);
 
-	return val;
+	return 0;
 }
 
 static void nv_c2c_pmu_check_status(struct nv_c2c_pmu *c2c_pmu, u32 instance)
@@ -333,13 +333,14 @@ static u32 nv_c2c_ctr_offset[C2C_NUM_EVENTS] = {
 	[C2C_EVENT_OUT_WR_REQ] = C2C_OUT_WR_REQ_CNTR,
 };
 
-static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
+static int nv_c2c_pmu_read_counter(struct perf_event *event, u64 *count)
 {
 	u32 ctr_id, ctr_offset, filter_mask, filter_idx, inst_idx;
 	unsigned long *inst_mask;
 	DECLARE_BITMAP(filter_bitmap, C2C_NR_PEER_MAX);
 	struct nv_c2c_pmu *c2c_pmu = to_c2c_pmu(event->pmu);
-	u64 val = 0;
+	u64 val = 0, tmp;
+	int ret;
 
 	filter_mask = get_filter_mask(event);
 	bitmap_from_arr32(filter_bitmap, &filter_mask, c2c_pmu->nr_peer);
@@ -360,28 +361,36 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
 			if (ctr_id == C2C_EVENT_CYCLES)
 				return read_reg64_hilohi(
 					c2c_pmu->base[inst_idx] + ctr_offset,
-					HILOHI_MAX_POLL);
+					HILOHI_MAX_POLL, count);
 
 			/*
 			 * For other events, sum up the counts from all instances.
 			 */
-			val += read_reg64_hilohi(
+			ret = read_reg64_hilohi(
 				c2c_pmu->base[inst_idx] + ctr_offset,
-				HILOHI_MAX_POLL);
+				HILOHI_MAX_POLL, &tmp);
+			if (ret)
+				return ret;
+
+			val += tmp;
 		}
 	}
 
-	return val;
+	*count = val;
+	return 0;
 }
 
 static void nv_c2c_pmu_event_update(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
 	u64 prev, now;
+	int ret;
 
 	do {
 		prev = local64_read(&hwc->prev_count);
-		now = nv_c2c_pmu_read_counter(event);
+		ret = nv_c2c_pmu_read_counter(event, &now);
+		if (ret)
+			return;
 	} while (local64_cmpxchg(&hwc->prev_count, prev, now) != prev);
 
 	local64_add(now - prev, &event->count);

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3


