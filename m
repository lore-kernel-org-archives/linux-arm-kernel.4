Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1C9606FC76
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YmpB5PVJ;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=H3fwR8MM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W6MRJp9MbeW2K4FpjjKZu4V/4B3S2ZGal7an0x9/bjo=; b=YmpB5PVJFNAVSU
	fPwBldPeJoJefVyf4KNusjGOCUqZhiNSqnPjy/9ViFCyfds2Rfz5ajYSJoNgnS+zD/GxGOpoXe/es
	WbMWUV1z//mvjr9yWktYejBfs+n41FzquoODiUqjM8eGuTaDgTLqFzHqhyflRe3VPfJW4pqOzc8j/
	0GeQKyKYRP3LUVyJWXkZ84nIn5WveCV+E4Ry0EQZRTKOejdedJ0ATo20smnhv6UzdMrRNglnqXwly
	x/sIc8em3z2RGv9eOCAdpG4iWdEYWa1Y8zH4LuZLK5UXAh5ErYz3lQL41+pmXuhIUemRUkUsFEXWw
	Ds5b1thip0rK3amVtiYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXLn-00000005RHt-2Pj9;
	Mon, 07 Dec 2026 11:57:47 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXLh-00000005RDJ-129h
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:57:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644659; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W6MRJp9MbeW2K4FpjjKZu4V/4B3S2ZGal7an0x9/bjo=;
	b=H3fwR8MM2r/QEyvpIeF+RZAXWs0b+LESDBIqPEZUU2KWrDQULXxYIoM+UEE6Ox4CkVKvAlOlO/eLrzHCy+23YN0Hs0hq95L5EcZHts0ekHa0dlU3NW+bQW87DbcrVJ6Yk4DB/AbAsokMZOC8BF+6azyO5teK6IL2q3NRrm2f3aM=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVptzY_1796644656;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVptzY_1796644656 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:36 +0800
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
Subject: [PATCH v4 05/33] iommu/generic_pt: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:23 +0800
Message-ID: <20261207115651.989223-6-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_035742_051842_7D5A611D 
X-CRM114-Status: GOOD (  25.93  )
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

Extend the Generic Page Table framework to implement
iova_to_phys_length. The new API matches the struct iommu_domain_ops
callback: it translates the range starting at @iova and ending at
@last_iova (inclusive) and returns both the physical address and the
length of the physically contiguous mapping.

The walk is now like unmap: it keeps walking entries and stops walking
when it hits a physical address discontiguity, the stop point defines
the result length. Consecutive entries at the same level with the same
size and a physically contiguous output address are merged, with sizes
computed through log2_to_int(). The returned physical address is
adjusted with the offset of @iova within its mapping granularity and
the length is measured from @iova, clamped to @last_iova. When
@mapped_length is NULL the accumulation is skipped and only a single
entry is translated.

Translation failure now returns PHYS_ADDR_MAX instead of 0,
implementing the "PHYS_ADDR_MAX would be a better error code" vision
noted by commit 41cdc2a3d41b ("iommupt: Return zero for invalid
iova_to_phys() ranges"). The old iova_to_phys() is kept as a thin
wrapper around the new implementation that converts PHYS_ADDR_MAX back
to 0 to preserve its historical external behavior.

Update the IOMMU_PT_DOMAIN_OPS macro to set .iova_to_phys_length.

Also convert the iommufd selftest iommufd_test_md_check_pa() from the
direct ops->iova_to_phys call to iommu_iova_to_phys() in this commit to
maintain bisectability: after IOMMU_PT_DOMAIN_OPS flips to
.iova_to_phys_length, ops->iova_to_phys becomes NULL for mock domains.

The length of the inclusive [@iova, @last_iova] range is computed
through the core iommu_iova_range_len() helper, which saturates at
SIZE_MAX so that a range spanning the whole address space cannot wrap
around to 0, and the same-level scan stops as soon as the accumulated
segment already covers @last_iova, since no further entry can extend
the reported length.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/generic_pt/iommu_pt.h | 148 +++++++++++++++++++++++-----
 drivers/iommu/iommufd/selftest.c    |   2 +-
 include/linux/generic_pt/iommu.h    |  11 ++-
 3 files changed, 133 insertions(+), 28 deletions(-)

diff --git a/drivers/iommu/generic_pt/iommu_pt.h b/drivers/iommu/generic_pt/iommu_pt.h
index 837d835e4fad..ebc51da45688 100644
--- a/drivers/iommu/generic_pt/iommu_pt.h
+++ b/drivers/iommu/generic_pt/iommu_pt.h
@@ -180,57 +180,159 @@ static inline unsigned int compute_best_pgsize(struct pt_state *pts,
 				      pts->range->va, pts->range->last_va, oa);
 }
 
-static __always_inline int __do_iova_to_phys(struct pt_range *range, void *arg,
-					     unsigned int level,
-					     struct pt_table_p *table,
-					     pt_level_fn_t descend_fn)
+struct iova_to_phys_length_data {
+	pt_oaddr_t phys;
+	pt_vaddr_t seg_end;
+	pt_vaddr_t last_va;
+	bool want_length;
+};
+
+static __always_inline int __do_iova_to_phys_length(struct pt_range *range,
+						    void *arg,
+						    unsigned int level,
+						    struct pt_table_p *table,
+						    pt_level_fn_t descend_fn)
 {
 	struct pt_state pts = pt_init(range, level, table);
-	pt_oaddr_t *res = arg;
+	struct iova_to_phys_length_data *data = arg;
+	unsigned int entry_lg2sz;
+	pt_vaddr_t entry_sz;
+	pt_vaddr_t seg_start;
+	pt_oaddr_t expected_oa;
 
 	switch (pt_load_single_entry(&pts)) {
-	case PT_ENTRY_EMPTY:
-		return -ENOENT;
+	case PT_ENTRY_OA:
+		break;
 	case PT_ENTRY_TABLE:
 		return pt_descend(&pts, arg, descend_fn);
-	case PT_ENTRY_OA:
-		*res = pt_entry_oa_exact(&pts);
+	default:
+		return -ENOENT;
+	}
+
+	data->phys = pt_entry_oa_exact(&pts);
+
+	/*
+	 * Without a length request only this entry is translated, skip
+	 * the accumulation scan entirely.
+	 */
+	if (!data->want_length)
 		return 0;
+
+	entry_lg2sz = pt_entry_oa_lg2sz(&pts);
+	entry_sz = log2_to_int(entry_lg2sz);
+	seg_start = log2_set_mod(range->va, 0, entry_lg2sz);
+	data->seg_end = seg_start + entry_sz;
+
+	/*
+	 * Scan the remaining entries at this level. The walk may be
+	 * at the top level for formats that support top-level leaf
+	 * entries (e.g. BCM2712's 4MB leaf at level 1). The number
+	 * of items in the table is used as the scan upper bound.
+	 */
+	pts.end_index = log2_to_int_t(unsigned int, pt_num_items_lg2(&pts));
+	expected_oa = pt_entry_oa(&pts) + entry_sz;
+	pt_next_entry(&pts);
+
+	while (pts.index < pts.end_index && data->seg_end <= data->last_va) {
+		pt_load_entry(&pts);
+		if (pts.type != PT_ENTRY_OA)
+			break;
+		if (pt_entry_oa_lg2sz(&pts) != entry_lg2sz)
+			break;
+		if (pt_entry_oa(&pts) != expected_oa)
+			break;
+		data->seg_end += entry_sz;
+		expected_oa += entry_sz;
+		pt_next_entry(&pts);
 	}
-	return -ENOENT;
+
+	return 0;
 }
-PT_MAKE_LEVELS(__iova_to_phys, __do_iova_to_phys);
+
+PT_MAKE_LEVELS(__iova_to_phys_length, __do_iova_to_phys_length);
 
 /**
- * iova_to_phys() - Return the output address for the given IOVA
+ * iova_to_phys_length() - Translate an IOVA returning phys and length
  * @domain: Table to query
  * @iova: IO virtual address to query
+ * @last_iova: Last IO virtual address to translate (inclusive)
+ * @mapped_length: Output for the contiguous mapped length in bytes
  *
- * Determine the output address from the given IOVA. @iova may have any
- * alignment, the returned physical will be adjusted with any sub page offset.
+ * Walk the IOMMU page table to translate @iova to a physical address while
+ * also returning the length of the physically contiguous mapping through
+ * @mapped_length. The walk is like unmap: it keeps walking entries and stops
+ * walking when it hits a physical address discontiguity, the stop point
+ * defines the result length.
+ *
+ * @iova may have any alignment, the returned physical address is adjusted
+ * with any sub page offset, and the length is measured from @iova to the end
+ * of the contiguous segment, clamped to @last_iova. When @mapped_length is
+ * NULL the accumulation is skipped and only a single entry is translated.
  *
  * Context: The caller must hold a read range lock that includes @iova.
  *
- * Return: 0 if there is no translation for the given iova.
+ * Return: The physical address, or PHYS_ADDR_MAX if there is no translation
+ * for the given iova.
  */
-phys_addr_t DOMAIN_NS(iova_to_phys)(struct iommu_domain *domain,
-				    dma_addr_t iova)
+phys_addr_t DOMAIN_NS(iova_to_phys_length)(struct iommu_domain *domain,
+					   dma_addr_t iova,
+					   dma_addr_t last_iova,
+					   size_t *mapped_length)
 {
 	struct pt_iommu *iommu_table =
 		container_of(domain, struct pt_iommu, domain);
+	struct iova_to_phys_length_data data = {
+		.want_length = mapped_length,
+		.last_va = last_iova,
+	};
 	struct pt_range range;
-	pt_oaddr_t res;
 	int ret;
 
+	if (WARN_ON_ONCE(iova > last_iova))
+		return PHYS_ADDR_MAX;
+
 	ret = make_range(common_from_iommu(iommu_table), &range, iova, 1);
+	/*
+	 * 41cdc2a3d41b ("iommupt: Return zero for invalid iova_to_phys()
+	 * ranges") noted "PHYS_ADDR_MAX would be a better error code".
+	 * The length returning API implements exactly that.
+	 */
 	if (ret)
-		return 0;
+		return PHYS_ADDR_MAX;
 
-	ret = pt_walk_range(&range, __iova_to_phys, &res);
-	/* PHYS_ADDR_MAX would be a better error code */
+	ret = pt_walk_range(&range, __iova_to_phys_length, &data);
 	if (ret)
-		return 0;
-	return res;
+		return PHYS_ADDR_MAX;
+
+	if (mapped_length) {
+		size_t maxlen = iommu_iova_range_len(iova, last_iova);
+
+		*mapped_length = min_t(size_t, (size_t)(data.seg_end - iova),
+				       maxlen);
+	}
+	return data.phys;
+}
+EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys_length), "GENERIC_PT_IOMMU");
+
+/**
+ * iova_to_phys() - Return the output address for the given IOVA
+ * @domain: Table to query
+ * @iova: IO virtual address to query
+ *
+ * Determine the output address from the given IOVA. @iova may have any
+ * alignment, the returned physical will be adjusted with any sub page offset.
+ *
+ * Context: The caller must hold a read range lock that includes @iova.
+ *
+ * Return: 0 if there is no translation for the given iova.
+ */
+phys_addr_t DOMAIN_NS(iova_to_phys)(struct iommu_domain *domain,
+				    dma_addr_t iova)
+{
+	phys_addr_t phys = DOMAIN_NS(iova_to_phys_length)(domain, iova, iova,
+							  NULL);
+
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
 }
 EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys), "GENERIC_PT_IOMMU");
 
diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..7182759996d0 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1222,7 +1222,7 @@ static int iommufd_test_md_check_pa(struct iommufd_ucmd *ucmd,
 		pfn = page_to_pfn(pages[0]);
 		put_page(pages[0]);
 
-		io_phys = mock->domain.ops->iova_to_phys(&mock->domain, iova);
+		io_phys = iommu_iova_to_phys(&mock->domain, iova);
 		if (io_phys !=
 		    pfn * PAGE_SIZE + ((uintptr_t)uptr % PAGE_SIZE)) {
 			rc = -EINVAL;
diff --git a/include/linux/generic_pt/iommu.h b/include/linux/generic_pt/iommu.h
index 13ebb72a67de..d6ae494670e2 100644
--- a/include/linux/generic_pt/iommu.h
+++ b/include/linux/generic_pt/iommu.h
@@ -251,6 +251,9 @@ struct pt_iommu_cfg {
 #define IOMMU_PROTOTYPES(fmt)                                                  \
 	phys_addr_t pt_iommu_##fmt##_iova_to_phys(struct iommu_domain *domain, \
 						  dma_addr_t iova);            \
+	phys_addr_t pt_iommu_##fmt##_iova_to_phys_length(                       \
+		struct iommu_domain *domain, dma_addr_t iova,                 \
+		dma_addr_t last_iova, size_t *mapped_length);                \
 	int pt_iommu_##fmt##_read_and_clear_dirty(                             \
 		struct iommu_domain *domain, unsigned long iova, size_t size,  \
 		unsigned long flags, struct iommu_dirty_bitmap *dirty);        \
@@ -267,11 +270,11 @@ struct pt_iommu_cfg {
 	IOMMU_PROTOTYPES(fmt)
 
 /*
- * A driver uses IOMMU_PT_DOMAIN_OPS to populate the iommu_domain_ops for the
- * iommu_pt
+ * A driver uses IOMMU_PT_DOMAIN_OPS to populate the iommu_domain_ops for
+ * the iommu_pt
  */
-#define IOMMU_PT_DOMAIN_OPS(fmt)                        \
-	.iova_to_phys = &pt_iommu_##fmt##_iova_to_phys
+#define IOMMU_PT_DOMAIN_OPS(fmt)                                          \
+	.iova_to_phys_length = &pt_iommu_##fmt##_iova_to_phys_length
 #define IOMMU_PT_DIRTY_OPS(fmt) \
 	.read_and_clear_dirty = &pt_iommu_##fmt##_read_and_clear_dirty
 
-- 
2.43.7


