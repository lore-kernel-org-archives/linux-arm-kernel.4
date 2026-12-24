Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A43606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qsw1HzEM;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E0geyj/Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PdMnVmM8hg40Q6/+q/ko5js2DowAEcoe5LMroLQxOJc=; b=Qsw1HzEMsYV4YP
	to8e+HSejI2diuH6oBgnDksOfJMiK3Dvap7xk1soo4PdBHI5xUu50cEbDn7vkHNgPR4umK3PsJO8l
	xhbp6o7gFvzlsCKW01JFs71OIwOlVtV6NWvcvgS75VYcVeSAD7p+85c3fBoKaXyjr1varyIe5ZBHv
	Jdk/Fi3kUmGlr1+EkW9ez2h5USieiGEru/vz+6km65ifqgVL+FfJ9zpHlJxkl9cjG7sQ8J4zArLkg
	/V6lCIJu4CNrjWR/b8huxIIG6BGfso4WQrDyZzoLeOt1tdvHF/sOZ+qdM755WFngyuiKpylN3/T82
	MPinCaSBKcH+/KLYPncg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMD-0000000EdD6-0BwS;
	Thu, 24 Dec 2026 07:35:25 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdLr-0000000Ed4e-19CZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:35:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097700; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PdMnVmM8hg40Q6/+q/ko5js2DowAEcoe5LMroLQxOJc=;
	b=E0geyj/Qd4OcC/UX9p0/Itc8WUN4ql4Sk0qAthhNacyo9KuVGQwy2sS6Mpyq6G0TuzNq36sywD8nd+qB+zRHUlvyA+W6Pw293vk8A8Ga5UHjWZyw96inkCYYIgt6qMhrYkB71BMuxoNCjFRxZldUPTsqNHYABplPM53FqiYdYP4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIPoVyF_1798097694;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoVyF_1798097694 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:34:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Date: Thu, 24 Dec 2026 15:34:54 +0800
Message-ID: <20261224073454.2881625-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
References: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233503_666115_FEBDF894 
X-CRM114-Status: GOOD (  12.16  )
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

Commit 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id
matching") included variant and revision bits in every match. This
dropped the existing product-only behavior for legacy PMUs when either
field is nonzero.

Restrict product-only matching to legacy products that have no exact
variant/revision entries: 0x104, 0x105 and 0x106. Keep exact matching for
0x103 and 0x2CF, which are shared by legacy and newer implementations,
so an unknown version of those products selects the generic
terminator entry rather than inheriting another implementation's events
or operations. Add the observed SCF variant/revision 0x2CF7B000 as an
exact entry.

Use the existing single-pass per-entry prodid_mask lookup without new
helpers or hardcoded mask checks. Document the table invariant that
products with exact entries do not also carry product-only entries.

Qoder, an AI coding assistant, helped analyze the matching policy, develop
the fix and draft this description.

Fixes: 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id matching")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---

v2: Drop nv_cspmu_product_has_exact_entry() and nv_cspmu_match_get() in favor of
    the original single-pass per-entry prodid_mask loop, addressing Sashiko's
    review of hardcoded mask equality and overlapping-entry shadowing. Add the
    table invariant comment above nv_cspmu_match[] so exact-mask and legacy
    product-only mask products stay disjoint. Table masks and 0x2CF7B000 entry
    are unchanged from v1. Rebased onto current mainline 902b6b938e50 (v1 applied
    cleanly with no code change).
    Link: https://lore.kernel.org/all/sashiko-outbox-281935@kernel.org/
v1: https://lore.kernel.org/all/20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com/

Validation (ARM64): W=1 nvidia_cspmu.o, full Image/modules and W=1
M=drivers/perf/arm_cspmu modules pass. Direct production nv_cspmu_init_ops()
KUnit in QEMU passes 10/10; identical test on pre-fix base fails exactly the
4 legacy recovery cases (6/10 pass). Separate exhaustive C check over all
2^32 pmiidr values shows 0 mismatches between this lookup and v1's policy.
Real hardware NOT_RUN.


 drivers/perf/arm_cspmu/nvidia_cspmu.c | 29 ++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index 1e9e52cbec09..7315d6bcfa36 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -63,6 +63,7 @@
 #define NV_GENERIC_FILTER_ID_MASK    GENMASK_ULL(31, 0)
 
 #define NV_PRODID_MASK	(PMIIDR_PRODUCTID | PMIIDR_VARIANT | PMIIDR_REVISION)
+#define NV_PRODID_LEGACY_MASK	PMIIDR_PRODUCTID
 
 #define NV_FORMAT_NAME_GENERIC	0
 
@@ -802,6 +803,10 @@ struct nv_cspmu_match {
 	struct arm_cspmu_impl_ops ops;
 };
 
+/*
+ * Products with NV_PRODID_MASK entries must not also use NV_PRODID_LEGACY_MASK,
+ * so an unknown version selects the generic terminator entry.
+ */
 static const struct nv_cspmu_match nv_cspmu_match[] = {
 	{
 	  .prodid = 0x10300000,
@@ -823,7 +828,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10400000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c1_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -841,7 +846,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10500000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c0_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -859,7 +864,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10600000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_cnvlink_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -893,6 +898,24 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.init_data = NULL
 	  },
 	},
+	{
+	  .prodid = 0x2CF7B000,
+	  .prodid_mask = NV_PRODID_MASK,
+	  .name_pattern = "nvidia_scf_pmu_%u",
+	  .name_fmt = NAME_FMT_SOCKET,
+	  .template_ctx = {
+		.event_attr = scf_pmu_event_attrs,
+		.format_attr = scf_pmu_format_attrs,
+		.filter_mask = 0x0,
+		.filter_default_val = 0x0,
+		.filter2_mask = 0x0,
+		.filter2_default_val = 0x0,
+		.get_filter = nv_cspmu_event_filter,
+		.get_filter2 = NULL,
+		.data = NULL,
+		.init_data = NULL
+	  },
+	},
 	{
 	  .prodid = 0x2CF20000,
 	  .prodid_mask = NV_PRODID_MASK,
-- 
2.47.3


