Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97F3606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 22:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRpb9prZ;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=PSGLb4Ck
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IGoVGgae9IqtkydPDIUE9jZcpe/OF/xhvOwWS6Wj7xM=; b=KRpb9prZxDn+bvsqJu8LJSTQzc
	WVA22ysYqlz9z8JeUf57AjPp4EhDUL5HsUfD2SFxw1ayx1lbJdj4Rj9/C/dSprKtkuhq+18UpfK8i
	cpk9FvLwChtmvh0+CrI0lnC9I6cyRS+ZQ0dAu3efm8Q1llMO+x0hPl7oM1daqeGeuqSddbaTQK6nn
	qVOP+Fj3mkda/YKps+LJ+FiyDS/m3m0KHCnidViyqrtSoqTfYctzxrdF4kLHZ0GPiVLiCvqyhqyFV
	aX90WPI5uHMLZ+hh3RHfsdEijn4DruZS4ASiGKFE6LFzpIj5aVw1Rm4TfX3vAxga6cuFm0LI0rC0u
	wgJj4s5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifiQ-00000004iAs-2OlD;
	Tue, 29 Dec 2026 22:30:46 +0000
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.26.1.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifiG-00000004i6T-2a5y
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 22:30:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798583436; x=1830119436;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IGoVGgae9IqtkydPDIUE9jZcpe/OF/xhvOwWS6Wj7xM=;
  b=PSGLb4CkqVKhu0n9qjZ3VtMDdVa3l1PFyhPBEBRYb5AxVKkkvNq4DrCi
   q/fcs/CiNTqlrND6rWc9BLEDKoGE67EcCkK6MiZjw5OXnmJmelJ3X6XpP
   N69SqaEFescmJurCr6Mi1qKe88TG/scUfOXRIqIuHXquu1chdpo8prOJr
   i/lrwjl0KFwWZvhBFmxNBZCkntRF+10SZuJgDYzSeDuRQL3AYPeYm665J
   tS50Ez6HFsU6SOUf7Bd1J7djLt/aC9YgWIvlfMHM6QwVHR0rYWGkBUrOC
   5F4amfZAylCookdyU4oOEdxTxX37LrV0GOYn+YxItMwZwdgJgEAEIu1XU
   Q==;
X-CSE-ConnectionGUID: ZjCCJg9wTIyfctNKvTcXAQ==
X-CSE-MsgGUID: aNO4P5k6TbaGf+Hwr8MjUg==
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="38460839"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:30:32 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14510]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.24:2525] with esmtp (Farcaster)
 id f5df8857-9b2f-4ca0-ab36-56084f54ad41; Tue, 29 Dec 2026 22:30:32 +0000 (UTC)
X-Farcaster-Flow-ID: f5df8857-9b2f-4ca0-ab36-56084f54ad41
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:32 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:31 +0000
From: Jay Wang <wanjay@amazon.com>
To: <stable@vger.kernel.org>
CC: Jason Gunthorpe <jgg@nvidia.com>, Will Deacon <will@kernel.org>, "Mostafa
 Saleh" <smostafa@google.com>, Pranjal Shrivastava <praan@google.com>,
	"Nicolin Chen" <nicolinc@nvidia.com>, Vijayanand Jitta
	<vijayanand.jitta@oss.qualcomm.com>, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jean-Philippe Brucker <jpb@kernel.org>,
	<iommu@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 6.12.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Tue, 29 Dec 2026 22:30:30 +0000
Message-ID: <20261229223030.15535-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261107051857-failed-6.12-84c6089a365f@kernel.org>
References: <20261107051857-failed-6.12-84c6089a365f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_143036_708625_CB1E2C45 
X-CRM114-Status: GOOD (  27.29  )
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
[ 6.12: This tree does not have the arm_smmu_invs based invalidation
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
index d0007e8b96aa..b8ed316ea007 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -263,6 +263,9 @@ stable kernels.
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
index 6cb2fbf43037..14d3b8c12191 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
@@ -209,6 +209,13 @@ bool arm_smmu_sva_supported(struct arm_smmu_device *smmu)
 	if (vabits_actual == 52)
 		feat_mask |= ARM_SMMU_FEAT_VAX;
 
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
index 5e19fce65e2b..3eef7fcb4074 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2263,6 +2263,38 @@ static void arm_smmu_tlb_inv_range_domain(unsigned long iova, size_t size,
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
@@ -2275,6 +2307,16 @@ void arm_smmu_tlb_inv_range_asid(unsigned long iova, size_t size, int asid,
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
@@ -4137,6 +4179,7 @@ static int arm_smmu_device_reset(struct arm_smmu_device *smmu)
 #define IIDR_IMPLEMENTER_ARM		0x43b
 #define IIDR_PRODUCTID_ARM_MMU_600	0x483
 #define IIDR_PRODUCTID_ARM_MMU_700	0x487
+#define IIDR_PRODUCTID_ARM_MMU_S3	0x498
 
 static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
 {
@@ -4166,6 +4209,14 @@ static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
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
index 1e9952ca989f..fa64de1d6fdd 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
@@ -733,6 +733,11 @@ struct arm_smmu_device {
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

base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
-- 
2.47.3


