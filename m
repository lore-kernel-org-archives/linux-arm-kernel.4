Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2374606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lwd6XaBJ;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BKdOIf6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qfr1wSddq7nRLidCofdxyvllxiHCrxZE1pZffs1ObM0=; b=lwd6XaBJrVUKJx
	neX9L7dlTJ4Eh2mENR/fBYPsGONnpGlV1xQr4qeZPAxrpx+oFL6ahFtcnO9Z3qwYnEEbhzuUX/F43
	Q+KTv7A87lgRFIuiirx+Pol/3kCf40tW7u80+ID9p3JoV/Rbrju3vf6ZtfoVGvxADcL7/E2yqY2px
	zjAsdS9mrGVHVMTH1VtUUHBCsugeCDWwBg8w3zYlPHuZAxPAarS9SYuXCwkoMrNcyF4+aBMoPrzsV
	nVk9/Hyun29CrixEiMVzeCZAqn1XU5zaKSLNCcxiT0DYgl6eQqHxkWpx0u2dVLvT4taMg98JAcjA+
	ypOUA0hxcr58qtxF6aKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarlB-00000008eaY-2Gag;
	Tue, 08 Dec 2026 09:45:21 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarl8-00000008eZO-38mk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:45:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796723212;
	bh=Qfr1wSddq7nRLidCofdxyvllxiHCrxZE1pZffs1ObM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BKdOIf6rEa/jhw1nmejly1GKpBXFJub9+3DdBnHGRF/tcUQDnzqtC8zgOoyL0XBID
	 rDaYQJbNfVGdvr0b5EPqXum7FoP0Bavv1qZv8oBzg2LLIy1GNLU7eby4Vas/n/8aYG
	 Wwo2hIfvYmY1SjqXtTjieIGg58Pm/hXPp9JFqClbQaKd87EtaJwFnrTby3VSl5oTiw
	 +dtO54dn54y8q+X1DEVhuI/gTkcB7LqJWAdkOAeK6yltYCnW+HhykB73iHLuC0DYLI
	 1gEIzcTa6lQ7NgStdChVEgc5ShOAim/msAa/2TpEakDClppEzVnWIqFjZwiWah1uxF
	 dW6x+sc1EtfEw==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 1/6] iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
Date: Tue,  8 Dec 2026 17:44:15 +0800
Message-ID: <20261208094420.1363742-2-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014519_129845_0EE8F505 
X-CRM114-Status: GOOD (  16.78  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARMv8.2 AArch64 stage-1 page table entries provide a 4-bit Page-Based
Hardware Attributes (PBHA) field in bits [62:59].

Mali CSF GPUs (drm/panthor) use ARM_64_LPAE_S1 page tables and can use
PBHA together with GPU SYSC_PBHA_OVERRIDE registers to control the
system-level cache (SLC) policy per mapping. On SoCs such as CIX Sky1,
display and other bus masters cannot access the SLC, so GPU mappings of
imported dma-bufs need to bypass the SLC while keeping GPU L2 caching
enabled. Clearing IOMMU_CACHE would also disable GPU L2 caching, so
PBHA is needed to override only the SLC policy.

Add IO_PGTABLE_QUIRK_ARM_PBHA for ARM_64_LPAE_S1 (rejecting it on
ARM_32_LPAE_S1) and define IO_PGTABLE_ARM_PBHA() and
IO_PGTABLE_ARM_PBHA_MASK in <linux/io-pgtable.h>. Reject non-zero PBHA
bits in arm_lpae_map_pages() when IO_PGTABLE_QUIRK_ARM_PBHA is not set.
Keep these definitions in <linux/io-pgtable.h> instead of
<linux/iommu.h> because PBHA is an ARM-specific page table attribute
used directly by io-pgtable users.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/iommu/io-pgtable-arm.c | 21 ++++++++++++++++++++-
 include/linux/io-pgtable.h     | 13 +++++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631a..2d9c0f08df48 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -10,7 +10,9 @@
 #define pr_fmt(fmt)	"arm-lpae io-pgtable: " fmt
 
 #include <linux/atomic.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/build_bug.h>
 #include <linux/io-pgtable.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
@@ -95,6 +97,7 @@
 					 ARM_LPAE_PTE_DBM)
 #define ARM_LPAE_PTE_ATTRINDX_SHIFT	2
 #define ARM_LPAE_PTE_nG			(((arm_lpae_iopte)1) << 11)
+#define ARM_LPAE_PTE_PBHA_MASK		GENMASK_ULL(62, 59)
 
 /* Stage-2 PTE */
 #define ARM_LPAE_PTE_HAP_FAULT		(((arm_lpae_iopte)0) << 6)
@@ -577,6 +580,11 @@ static arm_lpae_iopte arm_lpae_prot_to_pte(struct arm_lpae_io_pgtable *data,
 	if (data->iop.fmt != ARM_MALI_LPAE)
 		pte |= ARM_LPAE_PTE_AF;
 
+	if (data->iop.fmt == ARM_64_LPAE_S1 &&
+	    (data->iop.cfg.quirks & IO_PGTABLE_QUIRK_ARM_PBHA))
+		pte |= FIELD_PREP(ARM_LPAE_PTE_PBHA_MASK,
+				  FIELD_GET(IO_PGTABLE_ARM_PBHA_MASK, prot));
+
 	return pte;
 }
 
@@ -602,6 +610,10 @@ static int arm_lpae_map_pages(struct io_pgtable_ops *ops, unsigned long iova,
 	if (!(iommu_prot & (IOMMU_READ | IOMMU_WRITE)))
 		return -EINVAL;
 
+	if ((iommu_prot & IO_PGTABLE_ARM_PBHA_MASK) &&
+	    !(cfg->quirks & IO_PGTABLE_QUIRK_ARM_PBHA))
+		return -EINVAL;
+
 	prot = arm_lpae_prot_to_pte(data, iommu_prot);
 	ret = __arm_lpae_map(data, iova, paddr, pgsize, pgcount, prot, lvl,
 			     ptep, gfp, mapped);
@@ -997,11 +1009,15 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
 	typeof(&cfg->arm_lpae_s1_cfg.tcr) tcr = &cfg->arm_lpae_s1_cfg.tcr;
 	bool tg1;
 
+	BUILD_BUG_ON((IOMMU_READ | IOMMU_WRITE | IOMMU_CACHE | IOMMU_NOEXEC |
+		      IOMMU_MMIO | IOMMU_PRIV) & IO_PGTABLE_ARM_PBHA_MASK);
+
 	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_NS |
 			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
 			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
 			    IO_PGTABLE_QUIRK_ARM_HD |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_PBHA))
 		return NULL;
 
 	data = arm_lpae_alloc_pgtable(cfg);
@@ -1194,6 +1210,9 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
 static struct io_pgtable *
 arm_32_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
 {
+	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_PBHA)
+		return NULL;
+
 	if (cfg->ias > 32 || cfg->oas > 40)
 		return NULL;
 
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index e19872e37e06..3339f3a440d1 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -2,9 +2,17 @@
 #ifndef __IO_PGTABLE_H
 #define __IO_PGTABLE_H
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/iommu.h>
 
+/*
+ * Optional 4-bit Page-Based Hardware Attributes (PBHA) encoded in prot
+ * for ARM_64_LPAE_S1 tables configured with IO_PGTABLE_QUIRK_ARM_PBHA.
+ */
+#define IO_PGTABLE_ARM_PBHA_MASK		GENMASK(27, 24)
+#define IO_PGTABLE_ARM_PBHA(val)		FIELD_PREP(IO_PGTABLE_ARM_PBHA_MASK, (val))
+
 /*
  * Public API for use by IOMMU drivers
  */
@@ -93,6 +101,10 @@ struct io_pgtable_cfg {
 	 *	kernel bug, which would justify the WARN_ON().  But for GPU
 	 *	drivers, this could be under control of userspace.  Which
 	 *	deserves an error return, but not to spam dmesg.
+	 *
+	 * IO_PGTABLE_QUIRK_ARM_PBHA: (ARM 64-bit S1 format) Encode 4-bit
+	 *	Page-Based Hardware Attributes from IO_PGTABLE_ARM_PBHA()
+	 *	into leaf PTE bits [62:59].
 	 */
 	#define IO_PGTABLE_QUIRK_ARM_NS			BIT(0)
 	#define IO_PGTABLE_QUIRK_NO_PERMS		BIT(1)
@@ -103,6 +115,7 @@ struct io_pgtable_cfg {
 	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
 	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
 	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
+	#define IO_PGTABLE_QUIRK_ARM_PBHA		BIT(10)
 	unsigned long			quirks;
 	unsigned long			pgsize_bitmap;
 	unsigned int			ias;
-- 
2.53.0


