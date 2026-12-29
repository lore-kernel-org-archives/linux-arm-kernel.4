Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A02F606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 22:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+zXACwj;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AADohWJT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LooIQ+bdf9nxXUlKOdWJYq/fV0v7zSeNiPyG9qgMAS4=; b=U+zXACwj3conCvqBv9SS2cG/2j
	Dq1MRnpZc4gv+lmYLx9UZQo6KpRj997bHhepiuPs5BZ3gQ3CWc5SWGwxSL3CGM7oGP7wFti1wWy+8
	BEpjUY2Hv3R/TVIGxZGLIUp5SCe0SXp7wiSHJ2ffLR104kXKklj9SAjg9D0ghS2Ia5ALNjp/rw7DN
	iHwmDdTh1DLpMxXhGG9x1da1qHtS/iBkIZuQVj8p0ppDNgS5OXMI6nHrdsHl8wFC4EhcbFG+79+pI
	ckad6l30bFTkgd9wcxDemr6RQRh4SlgOkI3C6yQNY1P6FzxvNtuOVNXCnY2dYFJsU1vEJcnFlDwPr
	TgM5b94Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifiH-00000004i7J-20Mq;
	Tue, 29 Dec 2026 22:30:37 +0000
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.26.1.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifiE-00000004i6T-30gg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 22:30:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798583434; x=1830119434;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LooIQ+bdf9nxXUlKOdWJYq/fV0v7zSeNiPyG9qgMAS4=;
  b=AADohWJTBEiuSOyTml0v3N7ValJusaAFG9yU8dgPigzRQqZYn8Naryba
   2uF8GbPKPna6GBV5cPxR/a7RkyP07R9KOitpUe+ew8Uip1kEtb6uAyfqN
   /H/KTUKDYS/LEggZYDaGyuBxWGa+mZaw41v1NV6SadfLb0HQ0LMX795Mc
   3vHQLU9Zxc89a4AycUOChOYsNCiyDBdL7D0gawe3ycCQK/la5vLlPFnt1
   mFfxD/JS9YKbrv1GKJzkL3G8XBhegb0H6Qh1dOmLGFFGrXs+g2raIut5L
   OQ7Q+rqZtpkSUlcKxXMPQMepyj3G1MyyIuxyr9WTPO4+Y+lCW4hBeEeB5
   g==;
X-CSE-ConnectionGUID: hqdCMw+zTICdQnyzVSMaVg==
X-CSE-MsgGUID: dGh/3WPvT+eeHOkDaDuwcA==
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="38460836"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:30:31 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:4184]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.50.42:2525] with esmtp (Farcaster)
 id 6bd5100f-f418-4664-aaff-5e4e4b88ed46; Tue, 29 Dec 2026 22:30:30 +0000 (UTC)
X-Farcaster-Flow-ID: 6bd5100f-f418-4664-aaff-5e4e4b88ed46
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:30 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:30 +0000
From: Jay Wang <wanjay@amazon.com>
To: <stable@vger.kernel.org>
CC: Jason Gunthorpe <jgg@nvidia.com>, Will Deacon <will@kernel.org>, "Mostafa
 Saleh" <smostafa@google.com>, Pranjal Shrivastava <praan@google.com>,
	"Nicolin Chen" <nicolinc@nvidia.com>, Vijayanand Jitta
	<vijayanand.jitta@oss.qualcomm.com>, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jean-Philippe Brucker <jpb@kernel.org>,
	<iommu@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 6.18.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Tue, 29 Dec 2026 22:30:28 +0000
Message-ID: <20261229223028.15486-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261107050817-failed-6.18-84c6089a365f@kernel.org>
References: <20261107050817-failed-6.18-84c6089a365f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_143034_835376_11979FA0 
X-CRM114-Status: GOOD (  27.18  )
X-Spam-Score: -11.9 (-----------)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jason Gunthorpe <jgg@nvidia.com>

[ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

The erratum (MMU-700: #3777127, S3: #3673557) deals with under
invalidation of a CONT PTE grouping in the SMMU. The recommended work
around is to use a range invalidation that spans the entire CONT. The only
user of CONT in the kernel right now is through SVA sharing a CPU page
table that contains a CONT created by the mm.

Previously it was thought that this errata was dealt with because the
driver always uses range invalidation. However, there is a subtle detail
in the errata that the invalidation range must fully enclose the entire
CONT for it to work.

It seems that two sequential range invalidations, with a split point
falling inside a CONT grouping, will not prevent the errata.

The SMMU's range invalidation generation algorithm does not produce a
single invalidation for a single SVA invalidation request, nor does the mm
carefully align the SVA invalidation ranges to accommodate the splitting
of the invalidation into several ranges.

Thus, when processing a SVA invalidation, the range invalidation splitting
routine can generate a range invalidation that is split in the middle of
the CONT and risk under invalidation from this errata. This condition
could be triggered by a malicious userspace manipulating the TLB gathers
via mmap/mprotect/munmap.

Update the errata list to the include the S3 variation, detect the IOMMUs
that have it, and then have SVA invalidations use a simplified version of
the over invalidation algorithm from the tlbi rework series. This ensures
that a single range invalidation is issued for a single MMU notifier
callback and now the range invalidation is guarenteed to cover any posible
CONT.

Future work to add CONT to iommu_domain page tables should either use this
one-invalidate/one-range invalidation algorithm or disable CONT support in
the iommu_domain.

Cc: stable@vger.kernel.org
Cc: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Fixes: 3f1ce8e85ee0 ("iommu/arm-smmu-v3: Share process page tables")
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Pranjal Shrivastava <peaan@google.com>
Tested-by: Nicolin Chen <nicolinc@nvidia.com>
Tested-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Will Deacon <will@kernel.org>
[ 6.18: This tree does not have the arm_smmu_invs based invalidation
  (arm_smmu_domain_inv_range(), added in v7.1). SVA invalidation still
  goes through arm_smmu_tlb_inv_range_asid(), which has no other caller,
  so issue the single range command from there, with the same scale and
  num calculation, and fall back to invalidating the whole ASID when the
  scale does not fit. Commit 3b793983834e ("iommu/arm-smmu-v3: Update Arm
  errata") is not here either, so add the MMU S3 product ID and list only
  the two errata this change handles. ]
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 Documentation/arch/arm64/silicon-errata.rst   |  3 ++
 .../iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c   |  7 +++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c   | 51 +++++++++++++++++++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h   |  5 ++
 4 files changed, 66 insertions(+)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index fb9bc2a710a6..1c42d8e0706b 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -272,6 +272,9 @@ stable kernels.
 | ARM            | MMU-600         | #1076982,1209401| N/A                         |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | MMU-700         | #2268618,2812531| N/A                         |
+|                |                 | #3777127        |                             |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | MMU S3          | #3673557        | N/A                         |
 +----------------+-----------------+-----------------+-----------------------------+
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627       |
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
index 80b56d1501b1..426c39783e37 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
@@ -237,6 +237,13 @@ bool arm_smmu_sva_supported(struct arm_smmu_device *smmu)
 	if (system_supports_haft())
 		feat_mask |= ARM_SMMU_FEAT_HAFT;
 
+	/*
+	 * The workaround for ARM_SMMU_OPT_FULL_CONT_RANGE_INV requires range
+	 * invalidation support.
+	 */
+	if (smmu->options & ARM_SMMU_OPT_FULL_CONT_RANGE_INV)
+		feat_mask |= ARM_SMMU_FEAT_RANGE_INV;
+
 	if ((smmu->features & feat_mask) != feat_mask)
 		return false;
 
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 8a678910a18c..2a2f8ea9bf63 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2447,6 +2447,38 @@ static void arm_smmu_tlb_inv_range_domain(unsigned long iova, size_t size,
 	arm_smmu_atc_inv_domain(smmu_domain, iova, size);
 }
 
+/*
+ * Generate a range invalidation for ARM_SMMU_OPT_FULL_CONT_RANGE_INV by
+ * ensuring the entire SVA requested range is covered with a single range
+ * invalidation command. The scale is adjusted so that the range invalidation
+ * may extend past the end of the requested range. This ensures that any CONT
+ * the MM is invalidating is covered by a single range invalidation. TTL and
+ * LEAF are always 0 because this is only used by SVA.
+ */
+static bool arm_smmu_tlb_inv_single_range(struct arm_smmu_cmdq_ent *cmd,
+					  unsigned long iova, size_t size,
+					  struct arm_smmu_domain *smmu_domain)
+{
+	/* Get the leaf page size */
+	u8 tgsz_lg2 = __ffs(smmu_domain->domain.pgsize_bitmap);
+	u64 cur_tg = iova >> tgsz_lg2;
+	u64 num_tg = ((iova + size - 1) >> tgsz_lg2) - cur_tg + 1;
+	unsigned int scale = fls64((num_tg - 1) / 32);
+
+	if (scale > 31)
+		return false;
+
+	cmd->tlbi.num = DIV_ROUND_UP_ULL(num_tg, 1ULL << scale) - 1;
+	cmd->tlbi.scale = scale;
+	cmd->tlbi.leaf = false;
+	cmd->tlbi.ttl = 0;
+	/* Convert page size of 12,14,16 (log2) to 1,2,3 */
+	cmd->tlbi.tg = (tgsz_lg2 - 10) / 2;
+	cmd->tlbi.addr = cur_tg << tgsz_lg2;
+	arm_smmu_cmdq_issue_cmd_with_sync(smmu_domain->smmu, cmd);
+	return true;
+}
+
 void arm_smmu_tlb_inv_range_asid(unsigned long iova, size_t size, int asid,
 				 size_t granule, bool leaf,
 				 struct arm_smmu_domain *smmu_domain)
@@ -2459,6 +2491,16 @@ void arm_smmu_tlb_inv_range_asid(unsigned long iova, size_t size, int asid,
 			.leaf	= leaf,
 		},
 	};
+	/* SVA is the only user of this function */
+	bool single_range_inv =
+		smmu_domain->smmu->options & ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
+
+	if (single_range_inv && size > granule) {
+		if (!arm_smmu_tlb_inv_single_range(&cmd, iova, size,
+						   smmu_domain))
+			arm_smmu_tlb_inv_asid(smmu_domain->smmu, asid);
+		return;
+	}
 
 	__arm_smmu_tlb_inv_range(&cmd, iova, size, granule, smmu_domain);
 }
@@ -4366,6 +4408,7 @@ static int arm_smmu_device_reset(struct arm_smmu_device *smmu)
 #define IIDR_IMPLEMENTER_ARM		0x43b
 #define IIDR_PRODUCTID_ARM_MMU_600	0x483
 #define IIDR_PRODUCTID_ARM_MMU_700	0x487
+#define IIDR_PRODUCTID_ARM_MMU_S3	0x498
 
 static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
 {
@@ -4395,6 +4438,14 @@ static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
 			smmu->options |= ARM_SMMU_OPT_CMDQ_FORCE_SYNC;
 			/* Arm errata 2268618, 2812531 */
 			smmu->features &= ~ARM_SMMU_FEAT_NESTING;
+			/* Arm errata 3777127 */
+			smmu->options |= ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
+			break;
+		case IIDR_PRODUCTID_ARM_MMU_S3:
+			/* Arm errata 3673557 */
+			if (variant < 1 || (variant == 1 && revision < 1))
+				smmu->options |=
+					ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
 			break;
 		}
 		break;
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
index d65bbda8aac3..9afa24ffd155 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
@@ -779,6 +779,11 @@ struct arm_smmu_device {
 #define ARM_SMMU_OPT_MSIPOLL		(1 << 2)
 #define ARM_SMMU_OPT_CMDQ_FORCE_SYNC	(1 << 3)
 #define ARM_SMMU_OPT_TEGRA241_CMDQV	(1 << 4)
+/*
+ * Range invalidation is mandatory and one range invalidation must fully span an
+ * invalidated CONT
+ */
+#define ARM_SMMU_OPT_FULL_CONT_RANGE_INV (1 << 6)
 	u32				options;
 
 	struct arm_smmu_cmdq		cmdq;

base-commit: 68322516d3972657bbf338e17fd1dcad276aa2ad
-- 
2.47.3


