Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D28606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=scA0OV+1;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PfaPLCE1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lokzuDH29vEGPsWQb03oEOJfk1gQ6TdF6n9+9TV7rMU=; b=scA0OV+1U1cU4CVrXYZw8+BBoy
	Ix4J4SicjWnvs02/Uh1zLgBf8zTT99+YIdzLXrxg4ENVgjPtMDdx5UsUHymLMcPORNFDmNaxx9A+2
	V01+Qd8gCTGd7YSGCHZGR0J6gp8SNKZj/B9Fhh3MJH+pX+IqsEAQnDnzZiaX7WhkBZjo7lbHMEUP5
	HfgYKRPg8Nxcy7fOQ08J8nWXzVF6hfF66olD8xEu9oU0kDDZ71/wxZjHwIDv2A1uxzzFARYVBGz0y
	Zw+i9uemz5TCrhzm+Qu50Q2QEdwfDMq2pVtpy6A+OUGZmehyOuhwjh2u6z4B6jsCQcZabZm4e1QQw
	FrdBS+Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfg4n-00000008Xer-2WxT;
	Mon, 21 Dec 2026 16:17:29 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfg4j-00000008XeR-18gr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:17:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797869842; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lokzuDH29vEGPsWQb03oEOJfk1gQ6TdF6n9+9TV7rMU=;
	b=PfaPLCE1Jbjd6VUhomNpIfkaEYksyQm+VmOX/BI3t8DJveG2ch9XyykgzP8oU1R5WEIA4KyASfaYRO1sQOgDfCbpfLXFLJGHF4c17Lb6GwROMOvD2ebWgYHbeVKDE3qiNtlFPIIRT4Rl92m6wkHPiHd3tMelUVQ6B2dURJ7h26Y=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R941e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHwxjnu_1797869820;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHwxjnu_1797869820 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 00:17:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Date: Tue, 22 Dec 2026 00:16:58 +0800
Message-ID: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_081726_342075_536A9FA0 
X-CRM114-Status: GOOD (  15.89  )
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
X-Spam-Status: No, score=-28.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Restore product-only matching for products that have no version-specific
entries. Do not use this fallback for products with exact entries: an
unknown version must use the generic implementation rather than the
events and operations of another implementation sharing the product ID.
Add the observed SCF variant/revision as an exact entry.

Match exact entries first, use the generic implementation when a product
has exact entries but none matches, then try product-only legacy entries,
and finally fall back to the generic implementation.

Fixes: 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id matching")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 76 ++++++++++++++++++++++-----
 1 file changed, 63 insertions(+), 13 deletions(-)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..44ab9edf737f 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -63,6 +63,7 @@
 #define NV_GENERIC_FILTER_ID_MASK    GENMASK_ULL(31, 0)
 
 #define NV_PRODID_MASK	(PMIIDR_PRODUCTID | PMIIDR_VARIANT | PMIIDR_REVISION)
+#define NV_PRODID_LEGACY_MASK	PMIIDR_PRODUCTID
 
 #define NV_FORMAT_NAME_GENERIC	0
 
@@ -810,7 +811,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10400000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c1_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -828,7 +829,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10500000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c0_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -846,7 +847,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10600000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_cnvlink_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -880,6 +881,24 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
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
@@ -1001,26 +1020,57 @@ static char *nv_cspmu_format_name(const struct arm_cspmu *cspmu,
 			impl->name = default_op; \
 	} while (false)
 
+static bool nv_cspmu_product_has_exact_entry(u32 pmiidr)
+{
+	const struct nv_cspmu_match *match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_MASK &&
+		    FIELD_GET(PMIIDR_PRODUCTID, match->prodid) ==
+		    FIELD_GET(PMIIDR_PRODUCTID, pmiidr))
+			return true;
+	}
+
+	return false;
+}
+
+static const struct nv_cspmu_match *nv_cspmu_match_get(u32 pmiidr)
+{
+	const struct nv_cspmu_match *match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_MASK &&
+		    (match->prodid & NV_PRODID_MASK) ==
+		    (pmiidr & NV_PRODID_MASK))
+			return match;
+	}
+
+	/* Products with exact entries use generic for unknown versions. */
+	if (nv_cspmu_product_has_exact_entry(pmiidr))
+		return match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_LEGACY_MASK &&
+		    (match->prodid & NV_PRODID_LEGACY_MASK) ==
+		    (pmiidr & NV_PRODID_LEGACY_MASK))
+			return match;
+	}
+
+	/* The terminating entry is the generic implementation. */
+	return match;
+}
+
 static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 {
 	struct nv_cspmu_ctx *ctx;
 	struct device *dev = cspmu->dev;
 	struct arm_cspmu_impl_ops *impl_ops = &cspmu->impl.ops;
-	const struct nv_cspmu_match *match = nv_cspmu_match;
+	const struct nv_cspmu_match *match = nv_cspmu_match_get(cspmu->impl.pmiidr);
 
 	ctx = devm_kzalloc_obj(dev, struct nv_cspmu_ctx);
 	if (!ctx)
 		return -ENOMEM;
 
-	/* Find matching PMU. */
-	for (; match->prodid; match++) {
-		const u32 prodid_mask = match->prodid_mask;
-
-		if ((match->prodid & prodid_mask) ==
-		    (cspmu->impl.pmiidr & prodid_mask))
-			break;
-	}
-
 	/* Initialize the context with the matched template. */
 	memcpy(ctx, &match->template_ctx, sizeof(struct nv_cspmu_ctx));
 	ctx->name = nv_cspmu_format_name(cspmu, match);

