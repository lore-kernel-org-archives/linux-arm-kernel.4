Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7810606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KwyofQlM;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b0qRcWR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5mXTT4+NupgJHO3N+OlyWMxkh/1cV0EXX/nsm0ufsTY=; b=KwyofQlMkK0pjm+NfZ5DwIA73w
	l8ECSs0iWavKrp11Av3RJZanaSQAQ01DlGNZZ5pfxe65DW4pl0JGQuuHhe2qe5PpBDK4dBBJ/1XZM
	oc0FTpwt/QHCJvZw4qXAKXGYRstOJ7NXRTz/QWtbp0i6yGjscSkqqKpR5ql7nluypGrSgynzqYWAo
	eiAYJc9fZ9dAmcu5RmJMbHMi62yIYk05ett8zpqFDAgYiLuHuimNJnlFtVi0q0Pz4CR1u7mNJPJF3
	Ik2bCJhbfxTiWUvD43RyPNo+jRatN1os1W/3bWa8ZgKmnlUfYSyu3laSlLm49odAlW+eG05jMDKbm
	C+zjwnFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKz3-0000000D5qZ-1ijE;
	Wed, 23 Dec 2026 11:58:17 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKyz-0000000D5q6-3Y3F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:58:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798027089; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5mXTT4+NupgJHO3N+OlyWMxkh/1cV0EXX/nsm0ufsTY=;
	b=b0qRcWR+sSZiUONakjARrdlgyAowKJgPcoGRskL+18M3H6vUUr/uVlftDDDn5CgQFo/yHK2B6Xps9o9eM6INE3rXGF4VyXuFFtA/yVLac/1/LZnbbE9/Qvoz7np7mZZW7UF7wAXU9x9Sn4/g0tgob/+56neUSQrhfx40OC134Og=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIGSLbA_1798027072;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIGSLbA_1798027072 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 19:58:08 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf: nvidia: Preserve C2C GPU peer indices
Date: Wed, 23 Dec 2026 19:57:52 +0800
Message-ID: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_035814_444722_12533FE1 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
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

Keep peer_insts indexed by physical GPU slot. Build filter_default from
the enabled slots and iterate the full peer bitmap. Keep nr_peer as the
actual peer count for sysfs reporting. CPU and NVDLINK retain their
existing bit-0 defaults.

Direct production-function KUnit tests with mocked properties and MMIO
show the four GPU1-only cases failing before this change (5/9 tests
passing) and all nine cases passing after it. The controls cover
GPU0-only, GPU0+GPU1, no-GPU rejection, CPU and NVDLINK. ARM64 W=1 object,
Image and module builds pass.

Qoder, an AI coding assistant, helped analyze the index mismatch, develop
the fix and production-function KUnit tests, and draft this description.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_c2c_pmu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 8130dac67154..79f4b190136a 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -342,12 +342,12 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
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
@@ -831,6 +831,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		bitmap_from_arr32(c2c_pmu->peer_insts[0], &cpu_en, data->nr_inst);
 
 		c2c_pmu->nr_peer = 1;
+		c2c_pmu->filter_default = BIT(0);
 		c2c_pmu->attr_groups = nv_c2c_pmu_cpu_attr_groups;
 	} else {
 		u32 i;
@@ -850,6 +851,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 						data->nr_inst);
 
 				c2c_pmu->nr_peer++;
+				c2c_pmu->filter_default |= BIT(i);
 			}
 		}
 
@@ -862,8 +864,6 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		c2c_pmu->attr_groups = nv_c2c_pmu_gpu_attr_groups;
 	}
 
-	c2c_pmu->filter_default = (1 << c2c_pmu->nr_peer) - 1;
-
 	return 0;
 }
 
-- 
2.47.3


