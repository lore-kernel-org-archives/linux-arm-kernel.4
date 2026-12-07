Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF27606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xGYCE3oT;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yZYUCEpk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kvoR13mW9iIJFrb1xQBBKy1kE/4fbSxZttvcIHb+/gE=; b=xGYCE3oTJyQqu4
	NzJBZwxJLyyHZ7kYdXhNGxdE761hDiTzYwzSFV9fxpXwQBsgZJt3THwo82z7gJiPSKdSeJsxUdrb2
	CbWqbZ6ncTRK6nuipx6UMHtBsMw6jxHZxzEc478FIroA+CHidP1iY6SvH5i3t6G/WpphRzAvTTzop
	BuDuM+CApHx5ktOMf75TQCp0uGE9bPLTFF/ZlZ5jAVJUNXQwtNsQY49MVwOpBZRmcS/UEFzjjyjyl
	RZEW9U4EMbiPpiTFhOFwRmfEa3SZmgdXaavh+dObNshQTC2X/zGz6M+32Vh0lkvCpry9S8HiKQimc
	/ivARlPd0qFSLHhvjGmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXMv-00000005TPc-3uUY;
	Mon, 07 Dec 2026 11:58:57 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXM9-00000005Ro1-2bo0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:58:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644687; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=kvoR13mW9iIJFrb1xQBBKy1kE/4fbSxZttvcIHb+/gE=;
	b=yZYUCEpkJdiaus4awsmOEkkP1InozUz+jVQ2ZDnRG+Rrw39Jo+C2ps4O59NZMwrOyY0ImOyCoH5jQbRsBWMaEBkh2NI2ZH5xP1ddoRU8IVUfyCkMX4eL6mryA1StnWyEiYE5slTtKl6lwNUIv+fDRQBFjJIma0vyzEfF/CLuV/k=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuQ-_1796644684;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuQ-_1796644684 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:58:05 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 33/33] iommu: remove iova_to_phys from domain_ops and io_pgtable_ops
Date: Mon,  7 Dec 2026 19:56:51 +0800
Message-ID: <20261207115651.989223-34-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_035810_103047_49971892 
X-CRM114-Status: GOOD (  20.99  )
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that all drivers implement iova_to_phys_length and all callers
have migrated, remove the deprecated interfaces:

- Remove .iova_to_phys from struct iommu_domain_ops
- Remove .iova_to_phys from struct io_pgtable_ops
- Remove the legacy fallback path in iommu_iova_to_phys_length()
- Remove the per-format DOMAIN_NS(iova_to_phys) wrapper function and
  its EXPORT_SYMBOL_NS_GPL from generic_pt/iommu_pt.h, along with the
  IOMMU_PROTOTYPES declaration in include/linux/generic_pt/iommu.h.
  All in-tree callers have been converted, the old per-format exported
  symbol no longer has users.
- iommu_iova_to_phys() remains as a thin wrapper that directly calls
  the iova_to_phys_length op with NULL mapped_length, preserving the
  legacy 0-on-failure semantics for existing callers

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/generic_pt/iommu_pt.h | 22 ---------
 drivers/iommu/iommu.c               | 77 ++++++++++-------------------
 include/linux/generic_pt/iommu.h    |  2 -
 include/linux/io-pgtable.h          |  3 --
 include/linux/iommu.h               |  3 --
 5 files changed, 26 insertions(+), 81 deletions(-)

diff --git a/drivers/iommu/generic_pt/iommu_pt.h b/drivers/iommu/generic_pt/iommu_pt.h
index ebc51da45688..af23843eb6d4 100644
--- a/drivers/iommu/generic_pt/iommu_pt.h
+++ b/drivers/iommu/generic_pt/iommu_pt.h
@@ -314,28 +314,6 @@ phys_addr_t DOMAIN_NS(iova_to_phys_length)(struct iommu_domain *domain,
 }
 EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys_length), "GENERIC_PT_IOMMU");
 
-/**
- * iova_to_phys() - Return the output address for the given IOVA
- * @domain: Table to query
- * @iova: IO virtual address to query
- *
- * Determine the output address from the given IOVA. @iova may have any
- * alignment, the returned physical will be adjusted with any sub page offset.
- *
- * Context: The caller must hold a read range lock that includes @iova.
- *
- * Return: 0 if there is no translation for the given iova.
- */
-phys_addr_t DOMAIN_NS(iova_to_phys)(struct iommu_domain *domain,
-				    dma_addr_t iova)
-{
-	phys_addr_t phys = DOMAIN_NS(iova_to_phys_length)(domain, iova, iova,
-							  NULL);
-
-	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
-}
-EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys), "GENERIC_PT_IOMMU");
-
 struct pt_iommu_dirty_args {
 	struct iommu_dirty_bitmap *dirty;
 	unsigned int flags;
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index 1d3570a77328..2f2a8b39c590 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -2588,6 +2588,7 @@ phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
 				      size_t *mapped_length)
 {
 	size_t range_len, len;
+	size_t raw_len = 0;
 	phys_addr_t phys;
 
 	if (mapped_length)
@@ -2609,37 +2610,22 @@ phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
 		return iova;
 	}
 
-	if (domain->ops->iova_to_phys_length) {
-		size_t raw_len = 0;
-
-		phys = domain->ops->iova_to_phys_length(domain, iova,
-							last_iova,
-							mapped_length ? &raw_len :
-								NULL);
-		if (phys == PHYS_ADDR_MAX)
-			return PHYS_ADDR_MAX;
-		if (!mapped_length)
-			return phys;
-		/*
-		 * Commit the length only after success: the callback may
-		 * have written a non-zero length before failing, the
-		 * public interface guarantees *mapped_length is 0 on
-		 * failure.
-		 */
-		len = raw_len;
-	} else if (domain->ops->iova_to_phys) {
-		/* Legacy drivers can only translate a single entry */
-		phys = domain->ops->iova_to_phys(domain, iova);
-		if (!phys)
-			return PHYS_ADDR_MAX;
-		len = PAGE_SIZE;
-		if (mapped_length)
-			*mapped_length = len;
-		else
-			return phys;
-	} else {
+	if (!domain->ops->iova_to_phys_length)
 		return PHYS_ADDR_MAX;
-	}
+
+	phys = domain->ops->iova_to_phys_length(domain, iova, last_iova,
+						mapped_length ? &raw_len : NULL);
+	if (phys == PHYS_ADDR_MAX)
+		return PHYS_ADDR_MAX;
+	if (!mapped_length)
+		return phys;
+	/*
+	 * Commit the length only after success: the callback may
+	 * have written a non-zero length before failing, the
+	 * public interface guarantees *mapped_length is 0 on
+	 * failure.
+	 */
+	len = raw_len;
 
 	if (WARN_ON_ONCE(!len))
 		return PHYS_ADDR_MAX;
@@ -2654,20 +2640,12 @@ phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
 		size_t next_len = 0;
 		dma_addr_t next_iova = iova + len;
 
-		if (domain->ops->iova_to_phys_length) {
-			next_phys = domain->ops->iova_to_phys_length(domain,
-								     next_iova,
-								     last_iova,
-								     &next_len);
-			if (next_phys == PHYS_ADDR_MAX)
-				break;
-		} else {
-			next_phys = domain->ops->iova_to_phys(domain,
-							     next_iova);
-			if (!next_phys)
-				break;
-			next_len = PAGE_SIZE;
-		}
+		next_phys = domain->ops->iova_to_phys_length(domain,
+							     next_iova,
+							     last_iova,
+							     &next_len);
+		if (next_phys == PHYS_ADDR_MAX)
+			break;
 
 		if (phys > PHYS_ADDR_MAX - len || next_phys != phys + len)
 			break;
@@ -2691,13 +2669,10 @@ phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_addr_t iova)
 
 	if (domain->type == IOMMU_DOMAIN_IDENTITY)
 		return iova;
-	if (domain->ops->iova_to_phys_length) {
-		phys = domain->ops->iova_to_phys_length(domain, iova, iova, NULL);
-		return (phys == PHYS_ADDR_MAX) ? 0 : phys;
-	}
-	if (domain->ops->iova_to_phys)
-		return domain->ops->iova_to_phys(domain, iova);
-	return 0;
+	if (!domain->ops->iova_to_phys_length)
+		return 0;
+	phys = domain->ops->iova_to_phys_length(domain, iova, iova, NULL);
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
 }
 EXPORT_SYMBOL_GPL(iommu_iova_to_phys);
 
diff --git a/include/linux/generic_pt/iommu.h b/include/linux/generic_pt/iommu.h
index d6ae494670e2..ffedae6b0ea0 100644
--- a/include/linux/generic_pt/iommu.h
+++ b/include/linux/generic_pt/iommu.h
@@ -249,8 +249,6 @@ struct pt_iommu_cfg {
 
 /* Generate the exported function signatures from iommu_pt.h */
 #define IOMMU_PROTOTYPES(fmt)                                                  \
-	phys_addr_t pt_iommu_##fmt##_iova_to_phys(struct iommu_domain *domain, \
-						  dma_addr_t iova);            \
 	phys_addr_t pt_iommu_##fmt##_iova_to_phys_length(                       \
 		struct iommu_domain *domain, dma_addr_t iova,                 \
 		dma_addr_t last_iova, size_t *mapped_length);                \
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index 91eb3868d2d5..bcf5ff9fcdde 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -202,7 +202,6 @@ struct arm_lpae_io_pgtable_walk_data {
  *
  * @map_pages:    Map a physically contiguous range of pages of the same size.
  * @unmap_pages:  Unmap a range of virtually contiguous pages of the same size.
- * @iova_to_phys: Translate iova to physical address.
  * @iova_to_phys_length: Translate the iova range starting at @iova and ending
  *			at @last_iova (inclusive) to a physical address, and
  *			optionally report the mapped length. Returns the physical
@@ -228,8 +227,6 @@ struct io_pgtable_ops {
 	size_t (*unmap_pages)(struct io_pgtable_ops *ops, unsigned long iova,
 			      size_t pgsize, size_t pgcount,
 			      struct iommu_iotlb_gather *gather);
-	phys_addr_t (*iova_to_phys)(struct io_pgtable_ops *ops,
-				    unsigned long iova);
 	phys_addr_t (*iova_to_phys_length)(struct io_pgtable_ops *ops,
 					   dma_addr_t iova, dma_addr_t last_iova,
 					   size_t *mapped_length);
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index 1cc4b6a905fb..02c43429c39a 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -778,7 +778,6 @@ struct iommu_ops {
  *                         the requested, in which case the core re-invokes the
  *                         op for the remainder. The driver data structure must
  *                         be defined in include/uapi/linux/iommufd.h
- * @iova_to_phys: translate iova to physical address
  * @iova_to_phys_length: translate the iova range starting at @iova and ending
  *                       at @last_iova (inclusive) to a physical address, and
  *                       optionally report the contiguously mapped length.
@@ -822,8 +821,6 @@ struct iommu_domain_ops {
 	int (*cache_invalidate_user)(struct iommu_domain *domain,
 				     struct iommu_user_data_array *array);
 
-	phys_addr_t (*iova_to_phys)(struct iommu_domain *domain,
-				    dma_addr_t iova);
 	phys_addr_t (*iova_to_phys_length)(struct iommu_domain *domain,
 					   dma_addr_t iova,
 					   dma_addr_t last_iova,
-- 
2.43.7


