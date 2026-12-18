Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728BE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JC9ItBp3;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CGxCxJCw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/pB0jRmSzVLZufdy/lmmcqOmx9xWg18oi//b6U6SIAA=; b=JC9ItBp3GqLPU4p18r4vOyVRJ2
	dM35yOPm5tROUI6aFoAh35XjWx4AyITNdRcM4CVxU+HCzq+V7yHdPMr3GQ74Fm36rv8dV1pLaONRo
	fl29yOGMtc64dChKOTMQ6pXA3ZwHpogz7FLOnb5WwvljDyoAMdYOeYJ83bxtRHktLH8VcHVa9x/g7
	JcWeR07cl9BfC9aH2E/SsAe4OJcRcjLSeJg3NxLZoF2bA46aOOFGG4JIrrSq9aPtRFRM9bQVQDtmp
	kLn/3tnMQqAej08TaZROZq5AOtnYp6sZpscW4noOi1B0Yp+V0BZnZDrI083YGWG8R6+LU+6DP2WVv
	CFKXJI3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8Q-00000001HIu-48WW;
	Fri, 18 Dec 2026 06:08:06 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8N-00000001HHh-40BN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:08:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574081; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/pB0jRmSzVLZufdy/lmmcqOmx9xWg18oi//b6U6SIAA=;
	b=CGxCxJCwvUjzz3uW+TS/c5dWESPWzwbczuU3SPT2LZMp/IEGUMDhZhV2ZjOzllLVCO61MZ1FQaJnQNCwK7nqWthfA0dffXgBvpBXMu6Z5bN3u/CnrJWJpTNNPMiUcK8DjEtg0Zvu/dRXrbbz2XVMFIv5s2NaVvmCMKMNhsqjQP8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdYC0z_1797574077;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdYC0z_1797574077 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:00 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf: nvidia: Reject invalid CMEM event config bits
Date: Fri, 18 Dec 2026 14:07:55 +0800
Message-ID: <20261218060755.418936-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220804_180395_D52CB25F 
X-CRM114-Status: UNSURE (   9.83  )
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

The CMEM event helper masks config to its low two bits before checking
the event type. event_init consequently accepts arbitrary upper config
bits and silently aliases them to a valid event; for example, 0x6 is
accepted as event 0x2.

Validate the raw config against CMEM_LAT_NUM_EVENTS before using the
masked value. This rejects both reserved low-bit values and every upper
bit, matching the sole config:0-1 event format exposed by the driver.

Qoder, an AI coding assistant, helped develop this candidate and draft
the description. Build and source-model checks are not runtime or
hardware validation.

Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054254.386426-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/nvidia_t410_cmem_latency_pmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_cmem_latency_pmu.c b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
index f1eff644b0ba..4dee69e2ae92 100644
--- a/drivers/perf/nvidia_t410_cmem_latency_pmu.c
+++ b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
@@ -153,7 +153,7 @@ static int cmem_lat_pmu_event_init(struct perf_event *event)
 	u32 event_type = get_event_type(event);
 
 	if (event->attr.type != event->pmu->type ||
-	    event_type >= CMEM_LAT_NUM_EVENTS)
+	    event->attr.config >= CMEM_LAT_NUM_EVENTS)
 		return -ENOENT;
 
 	/*

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3


