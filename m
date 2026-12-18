Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15EF606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKwXkxNj;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mHPxMX70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lm6LcPcuCdeT0yBxZXMOGBxRLLLRHp4yzo+RuaA8MpQ=; b=hKwXkxNjkbE/XRwURCZaRUSfXm
	RAHE4Q9HrzlY6JuCCfyTd1d7VczaLjcUvTXVFcappjmLxu1iVp3kogqYucLYC2qGbC3VgOM2psUOg
	dGgD3Xu2XIRGKq5opxNA6MV79LbZCCd2B07SUePX9voYsm8OjPdpK2qMpsDjQ+q7VWFadIp8hFuTQ
	Vchj/RJ+o8rQhWVpn4dhclczISozuGbrIUeUdUp5k7pfpXdHqxlRSZ430KOdX4l7gMQ62Df6PvyJ8
	v7GXeptIWRZH1eM2LoAuK/W75DbTe4rF1Nc+lgS4vGi2CzuwJaJZGeJBEfEIL/GgFKhwGhJR62pdP
	ct7G+BNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8f-00000001HOJ-16eL;
	Fri, 18 Dec 2026 06:08:22 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8a-00000001HMI-3dTp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:08:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574093; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lm6LcPcuCdeT0yBxZXMOGBxRLLLRHp4yzo+RuaA8MpQ=;
	b=mHPxMX70dRS+aNbRBBj7/z2BWU959YskBHqkJycMlpCy/OyeDz0r+BSRh5St2QTVQUhpSeT6gR7SJVALZjKtxzlSTQ7BpXz5qd2kXctpmoKE5sZbArimf3hDpAW4sK4Q2WIaUj0/4gU7c3OfkpL2V4HSyXA4geepnzjDiw/y9IU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R821e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHddo91_1797574089;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHddo91_1797574089 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:13 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Use UCF cycle filter defaults
Date: Fri, 18 Dec 2026 14:08:07 +0800
Message-ID: <20261218060807.419054-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220818_543615_C9F03605 
X-CRM114-Status: UNSURE (   8.53  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Programmable UCF counters use ucf_pmu_event_filter(), which independently
selects all sources when no source is selected and all destinations when no
destination is selected. Cycle events instead use the generic filter
helper, leaving the unspecified class at zero for source-only or
destination-only filters.

Register a UCF-specific set_cc_filter callback that reuses
ucf_pmu_event_filter(), so cycle and programmable events apply the same
independent defaults. Other PMU implementations and the shared callback ABI
are unchanged.

Qoder, an AI coding assistant, helped analyze the filter mismatch, develop
the fix and source-derived checks, and draft this description. The model
and build checks are not runtime or hardware validation.

Fixes: f5caf26fd6c7 ("perf/arm_cspmu: nvidia: Add Tegra410 UCF PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/linux-arm-kernel/20261218054312.386643-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/arm_cspmu/nvidia_cspmu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..d5883b0837cd 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -420,6 +420,14 @@ static u32 ucf_pmu_event_filter(const struct perf_event *event)
 	return ret;
 }
 
+static void ucf_pmu_set_cc_filter(struct arm_cspmu *cspmu,
+				  const struct perf_event *event)
+{
+	u32 filter = ucf_pmu_event_filter(event);
+
+	writel(filter, cspmu->base0 + PMCCFILTR);
+}
+
 static u32 pcie_v2_pmu_bdf_val_en(u32 filter)
 {
 	const u32 bdf_en = FIELD_GET(NV_PCIE_V2_FILTER_BDF_EN, filter);
@@ -894,6 +902,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.filter2_default_val = 0x0,
 		.get_filter = ucf_pmu_event_filter,
 	  },
+	  .ops = { .set_cc_filter = ucf_pmu_set_cc_filter },
 	},
 	{
 	  .prodid = 0x10301000,

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3


