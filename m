Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AD0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dk8lHYwt;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jcqhOdhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UWBuDobAve/+stftr2g6eyck5z5M5n3HEkgXTxzUBSE=; b=Dk8lHYwt06AOTbAbt5W/bA9NOO
	aFhAx4K3uLM45sFk8Gj5KFEpGgmVYyxLwyMvHm26pvYD7aQM4gqUHsfDlM2YLE6HyNxM7uX52fo3P
	Cnk2xaDoUQhXrUgpHUfL+X69qWZ0vghwgvM7o0PcaDyZvHtcM5lCnT+Z0TL6oCOk0cuG7eBhhqU6X
	py+rgYU45mSvanT5v3z7XKrki1M9vzKs5tvFzvxSAiqGs+M7rfnXCD+FJkkimGYdB+Vj9v9/gjCkv
	mSpPNpLaW3nMFfTIBJB1bTCtsZGr+A04BfQuRH5QbqQrz015kjzGOHrj58lzjoxfYwfCBKo+ogICa
	R19Y7YfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8z-00000001HXT-2BxA;
	Fri, 18 Dec 2026 06:08:41 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR8s-00000001HTR-1Jv4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:08:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574111; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UWBuDobAve/+stftr2g6eyck5z5M5n3HEkgXTxzUBSE=;
	b=jcqhOdhCtEWBrSKq5vOl9BpyZEO498NCJ2edFULHdQMjzr0PlVCIdZOekJ3uW+AUI+MagczvmTASo3EP/roSf15EuiIBfYTLZ2cSy0uWiyuN7SaMc7ZAyQNmGOVSGddSjFTco8ZLnlA3NfEUPfnKng60jMN/7riiHIk1GoyeHw4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHdX6Ch_1797574109;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdX6Ch_1797574109 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:31 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Jon Hunter <jonathanh@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Fix TGT address mask example
Date: Fri, 18 Dec 2026 14:08:26 +0800
Message-ID: <20261218060826.419290-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220838_419799_9E9E0DD8 
X-CRM114-Status: UNSURE (   9.00  )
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

The TGT example uses base 0x10000 and mask 0xfff00 to describe the range
0x10000 through 0x100ff. With the documented comparison

  (addr & mask) == (base & mask)

the old mask compares only address bits 8-19 and ignores all other bits,
so 0x110000 matches too.

The base and mask formats are config1:0-63 and config2:0-63, and the
driver programs both as 64-bit values. Use 0xffffffffffffff00 to compare
every address bit above the low eight bits, without high-address aliases.

Qoder, an AI coding assistant, helped check the arithmetic and draft this
documentation correction. Arithmetic checks are not hardware validation.

Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054404.387317-1-jiangtianfeng@linux.alibaba.com/

Validation: five address/mask arithmetic checks passed; the old mask
reproduces the 0x110000 alias and the new mask rejects it. No hardware
validation was performed.
 Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst b/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
index 0656223b61d4..a1387bf5e999 100644
--- a/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
+++ b/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
@@ -347,7 +347,7 @@ Example usage:
 * Count event id 0x1 for accesses to PCIE BAR or CXL HDM address range
   0x10000 to 0x100FF on socket 0's PCIE RC-1::
 
-    perf stat -a -e nvidia_pcie_tgt_pmu_0_rc_1/event=0x1,dst_addr_base=0x10000,dst_addr_mask=0xFFF00,dst_addr_en=0x1/
+    perf stat -a -e nvidia_pcie_tgt_pmu_0_rc_1/event=0x1,dst_addr_base=0x10000,dst_addr_mask=0xFFFFFFFFFFFFFF00,dst_addr_en=0x1/
 
 CPU Memory (CMEM) Latency PMU
 -----------------------------

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3


