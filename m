Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2u7bu47;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WdA3tIhM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wzQ+VUelLyBFaAX9YGRRYY5fmMKENmIFKBwO3CWK6p4=; b=N2u7bu47sA/cqi
	shlwmDWt0q6b0Qq9OcLIsrC05MycPgmWICRQMrt2AMlPKO28+ivAXUIP5ulctyeBBQ/DdIZxZwqjf
	pi7YSsV11qPNflfe+jvQzA17/8QoDd+5iy012uAvygfRYDSIVt8Vm/U37d1xZR8kZQKW68OKO9vUm
	oEm+czM6Kl+wTVAAFrp/Ry9yaPn8I/3es8gfzMgoaxsM1ALxCZG4sMX1EOyF6Zey6nxapvqL9vAmK
	4U+frQ+fmaXxVyHfjYF2bY8BYfaLIJjhC5rnZzlgcAlNewE8B8GNCVDXAlbTC0nxRnA81AQpTq2gt
	wl2C2jjZRsYURVQu+W7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXMI-00000005SBD-1GYP;
	Mon, 07 Dec 2026 11:58:18 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXM1-00000005RaU-08oD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:58:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wzQ+VUelLyBFaAX9YGRRYY5fmMKENmIFKBwO3CWK6p4=;
	b=WdA3tIhMmHuLNwHHdcFdi8XNZOJFUi0KVXfhv2HZ54kyS61y6bQjiK5nePuarj7Kbb/bB7LFVhEzM1M6Hito3QmMBxnXPj9jSXp4jIHeCOkXQZ5qR68V9gUJyeIyZggWQk43+QtX0kVVotO7WHpoZNbK+MPDOLXZtI9XaD64gq0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuIA_1796644676;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuIA_1796644676 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:57 +0800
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
Subject: [PATCH v4 25/33] iommufd: use iova_to_phys_length for efficient unmap and phys lookup
Date: Mon,  7 Dec 2026 19:56:43 +0800
Message-ID: <20261207115651.989223-26-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_035801_921018_DAB8ACF7 
X-CRM114-Status: GOOD (  33.99  )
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

Rework batch_from_domain() and raw_pages_from_domain() to use
iommu_iova_to_phys_length(), so each page table walk resolves both the
physical address and the length of the physically contiguous span in a
single call, instead of walking the page tables once per PAGE_SIZE.

The core code now returns the largest physically contiguous length
together with the translation, so the callers do not open code any
merging of following pages: each while-loop iteration issues exactly one
iommu_iova_to_phys_length() call bounded by the requested index range,
then adds the whole contiguous span of pfns to the batch via
batch_add_pfn_num(), splitting the span into u32-sized segments as the
npfns counter in the batch is a u32.

The query is issued on the iova the index actually maps to, which is
unaligned only for the first page of an area that starts in the middle
of a CPU page; the returned physical address carries that same sub page
offset and is normalized down to the CPU page base before the pfns are
consumed. The end point of the query is
iopt_area_index_to_iova_last(area, last_index), the real end of the
requested index range within the area and the same helper the unmap
path uses, so a returned span can never run past the area. The span is
then rounded up to whole CPU pages and clamped to the remaining pages
of the requested range, keeping the index-based stepping identical to
the previous per-page loop.

If the domain cannot translate an iova, PHYS_ADDR_MAX is now returned
and propagated as -ENOENT instead of silently breaking out of the loop:
batch_from_domain(), batch_from_domain_continue() and
raw_pages_from_domain() return the error, and their callers in
pfn_reader_fill_span(), iopt_area_unpin_domain() and
iopt_pages_fill_from_domain() abort the operation, so a translation
failure can no longer leave a partially filled batch behind or make
iopt_area_unpin_domain() loop forever. iopt_area_unpin_domain() still
unmaps and unpins whatever the batch has already read before giving
up, so no pin is leaked.

iopt_pages_fill_xarray() previously discarded the return value of
iopt_pages_fill_from_domain() and went on to publish the (partially
filled) cur_pages into the pinned_pfns xarray even when a translation
had failed. It now checks the return and bails out to the existing
out_clean_xa path, which unfills the spans already written and returns
the error, so a domain read failure can no longer leave stale entries
behind in the xarray.

The old code silently filled the batch with garbage pfns in this
situation; userspace pin and page reading paths now see -ENOENT if a
mapping is unexpectedly lost, which is an intentional hardening.

iopt_get_phys(), the SW IOPT lookup used by the no-IOMMU IOAS_GET_PHYS
path, open coded the same per-page contiguity merging to report the
physically contiguous length starting at an iova. Convert it to a single
iommu_iova_to_phys_length() call bounded by both the end of the area and
the caller supplied maximum length. The core measures the length from
the (possibly unaligned) iova to the end of the contiguous segment and
clamps it to the requested last_iova, matching the previous
"PAGE_SIZE - offset_in_page(iova)" first chunk plus the per-page
extension, and the result is still capped by max_length. A translation
failure now returns -ENOENT to the ioctl instead of reporting a bogus
zero physical address.

This replaces the old "This is pretty slow, it would be nice to get the
page size back from the driver" comment, as the page size - and the
whole contiguous span - now comes back from the core in one walk.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/iommufd/io_pagetable.c |  51 +++---
 drivers/iommu/iommufd/pages.c        | 242 ++++++++++++++++++++++-----
 2 files changed, 218 insertions(+), 75 deletions(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 5ac736cf5bb5..1688d8572665 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -869,8 +869,9 @@ int iopt_get_phys(struct io_pagetable *iopt, unsigned long iova, u64 *paddr,
 	struct iopt_area *area;
 	struct iopt_pages *pages;
 	u64 max_length = *length;
-	u64 tmp_length = 0;
-	u64 tmp_paddr = 0;
+	u64 last_iova;
+	phys_addr_t phys;
+	size_t len = 0;
 	int rc = 0;
 
 	if (!max_length)
@@ -896,40 +897,28 @@ int iopt_get_phys(struct io_pagetable *iopt, unsigned long iova, u64 *paddr,
 		goto unlock_pages;
 	}
 
-	*paddr = iommu_iova_to_phys(area->storage_domain, iova);
-	tmp_length = min_t(u64, PAGE_SIZE - offset_in_page(iova),
-			   iopt_area_last_iova(area) - iova + 1);
-	tmp_paddr = *paddr;
 	/*
-	 * Return the physically contiguous length, capped by the caller
-	 * supplied range length.
+	 * Bound the query by both the end of the area and the caller supplied
+	 * maximum length, then let the core return the physical address and
+	 * the length of the physically contiguous segment starting at iova in
+	 * a single page table walk, instead of merging the following pages
+	 * with repeated per-page translations. iova may be unaligned, the
+	 * returned length is measured from iova to the end of the contiguous
+	 * segment and already clamped to last_iova.
 	 */
-	while (iova < iopt_area_last_iova(area)) {
-		unsigned long next_iova;
-		u64 next_paddr;
-
-		if (tmp_length >= max_length)
-			break;
-
-		if (check_add_overflow(iova, PAGE_SIZE, &next_iova))
-			break;
-
-		if (next_iova > iopt_area_last_iova(area))
-			break;
-
-		next_paddr = iommu_iova_to_phys(area->storage_domain, next_iova);
-
-		if (!next_paddr || next_paddr != tmp_paddr + PAGE_SIZE)
-			break;
+	if (check_add_overflow(iova, max_length - 1, &last_iova))
+		last_iova = U64_MAX;
+	last_iova = min_t(u64, last_iova, iopt_area_last_iova(area));
 
-		iova = next_iova;
-		tmp_paddr += PAGE_SIZE;
-		tmp_length += PAGE_SIZE;
+	phys = iommu_iova_to_phys_length(area->storage_domain, iova, last_iova,
+					 &len);
+	if (phys == PHYS_ADDR_MAX) {
+		rc = -ENOENT;
+		goto unlock_pages;
 	}
 
-	if (tmp_length > max_length)
-		tmp_length = max_length;
-	*length = tmp_length;
+	*paddr = phys;
+	*length = min_t(u64, len, max_length);
 
 unlock_pages:
 	mutex_unlock(&pages->mutex);
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index fcdbde007a9a..54802f7b794e 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -403,69 +403,185 @@ static bool batch_add_pfn(struct pfn_batch *batch, unsigned long pfn)
  * Fill the batch with pfns from the domain. When the batch is full, or it
  * reaches last_index, the function will return. The caller should use
  * batch->total_pfns to determine the starting point for the next iteration.
+ *
+ * Returns 0 on success or -ENOENT if the domain cannot translate an iova.
  */
-static void batch_from_domain(struct pfn_batch *batch,
-			      struct iommu_domain *domain,
-			      struct iopt_area *area, unsigned long start_index,
-			      unsigned long last_index)
+static int batch_from_domain(struct pfn_batch *batch,
+			     struct iommu_domain *domain,
+			     struct iopt_area *area,
+			     unsigned long start_index,
+			     unsigned long last_index)
 {
 	unsigned int page_offset = 0;
 	unsigned long iova;
+	dma_addr_t last_iova;
 	phys_addr_t phys;
 
 	iova = iopt_area_index_to_iova(area, start_index);
+	/*
+	 * The end point of every query is the real end of the requested
+	 * index range within the area, computed with the same helper the
+	 * unmap path uses, so a reported span can never run past the area.
+	 */
+	last_iova = iopt_area_index_to_iova_last(area, last_index);
 	if (start_index == iopt_area_index(area))
 		page_offset = area->page_offset;
 	while (start_index <= last_index) {
+		unsigned long remaining = last_index - start_index + 1;
+		unsigned long npages, i;
+		size_t len = 0;
+
 		/*
-		 * This is pretty slow, it would be nice to get the page size
-		 * back from the driver, or have the driver directly fill the
-		 * batch.
+		 * Resolve the physical address together with the length of
+		 * the physically contiguous mapping in a single page table
+		 * walk, so the whole contiguous span of pfns can be added to
+		 * the batch at once. Query the actual iova within the area,
+		 * the returned physical address carries the offset of the
+		 * iova within its CPU page, which is normalized below.
 		 */
-		phys = iommu_iova_to_phys(domain, iova) - page_offset;
-		if (!batch_add_pfn(batch, PHYS_PFN(phys)))
-			return;
-		iova += PAGE_SIZE - page_offset;
+		phys = iommu_iova_to_phys_length(domain, iova,
+						 last_iova, &len);
+		if (WARN_ON_ONCE(phys == PHYS_ADDR_MAX))
+			return -ENOENT;
+
+		/*
+		 * The first page of the area may be partially covered, its
+		 * iova starts at an offset within the CPU page and the
+		 * physical address carries the same offset. Normalize it to
+		 * the CPU page base, the skipped bytes belong to the same
+		 * pinned CPU page so extend the length to be measured from
+		 * the page base.
+		 */
+		if (page_offset) {
+			phys -= page_offset;
+			len += page_offset;
+		}
+
+		/*
+		 * Consume the CPU pages covered by the contiguous span,
+		 * which always starts at a CPU page base after the
+		 * normalization above. Round up as a span shorter than one
+		 * CPU page can happen when the IOMMU mapping granularity is
+		 * smaller than the CPU page size, still advance by one page
+		 * as the page translating the iova is fully covered by the
+		 * area. Clamp the span to the requested index range.
+		 */
+		npages = min_t(unsigned long, DIV_ROUND_UP(len, PAGE_SIZE),
+			       remaining);
+		if (!npages)
+			npages = 1;
+
+		/*
+		 * The npfns counter in the batch is a u32, add the span in
+		 * segments when it is too large. When the batch is full the
+		 * caller will come back with a new batch.
+		 */
+		for (i = 0; i < npages;) {
+			u32 nr = min_t(unsigned long, npages - i, MAX_NPFNS);
+
+			if (!batch_add_pfn_num(batch, PHYS_PFN(phys) + i, nr,
+					       BATCH_CPU_MEMORY))
+				return 0;
+			i += nr;
+		}
+
+		start_index += npages;
+		iova += npages * PAGE_SIZE - page_offset;
 		page_offset = 0;
-		start_index++;
 	}
+	return 0;
 }
 
-static struct page **raw_pages_from_domain(struct iommu_domain *domain,
-					   struct iopt_area *area,
-					   unsigned long start_index,
-					   unsigned long last_index,
-					   struct page **out_pages)
+static int raw_pages_from_domain(struct iommu_domain *domain,
+				 struct iopt_area *area,
+				 unsigned long start_index,
+				 unsigned long last_index,
+				 struct page **out_pages)
 {
 	unsigned int page_offset = 0;
 	unsigned long iova;
+	dma_addr_t last_iova;
 	phys_addr_t phys;
 
 	iova = iopt_area_index_to_iova(area, start_index);
+	/*
+	 * The end point of every query is the real end of the requested
+	 * index range within the area, computed with the same helper the
+	 * unmap path uses, so a reported span can never run past the area.
+	 */
+	last_iova = iopt_area_index_to_iova_last(area, last_index);
 	if (start_index == iopt_area_index(area))
 		page_offset = area->page_offset;
 	while (start_index <= last_index) {
-		phys = iommu_iova_to_phys(domain, iova) - page_offset;
-		*(out_pages++) = pfn_to_page(PHYS_PFN(phys));
-		iova += PAGE_SIZE - page_offset;
+		unsigned long remaining = last_index - start_index + 1;
+		unsigned long npages, i;
+		size_t len = 0;
+
+		/*
+		 * Resolve the physical address together with the length of
+		 * the physically contiguous mapping in a single page table
+		 * walk, so multiple struct page pointers can be filled per
+		 * walk when the IOMMU maps contiguous physical memory.
+		 * Query the actual iova within the area, the returned
+		 * physical address carries the offset of the iova within its
+		 * CPU page, which is normalized below.
+		 */
+		phys = iommu_iova_to_phys_length(domain, iova,
+						 last_iova, &len);
+		if (WARN_ON_ONCE(phys == PHYS_ADDR_MAX))
+			return -ENOENT;
+
+		/*
+		 * The first page of the area may be partially covered, its
+		 * iova starts at an offset within the CPU page and the
+		 * physical address carries the same offset. Normalize it to
+		 * the CPU page base, the skipped bytes belong to the same
+		 * pinned CPU page so extend the length to be measured from
+		 * the page base.
+		 */
+		if (page_offset) {
+			phys -= page_offset;
+			len += page_offset;
+		}
+
+		/*
+		 * Consume the CPU pages covered by the contiguous span,
+		 * which always starts at a CPU page base after the
+		 * normalization above. Round up as a span shorter than one
+		 * CPU page can happen when the IOMMU mapping granularity is
+		 * smaller than the CPU page size, still advance by one page
+		 * as the page translating the iova is fully covered by the
+		 * area. Clamp the span to the requested index range.
+		 */
+		npages = min_t(unsigned long, DIV_ROUND_UP(len, PAGE_SIZE),
+			       remaining);
+		if (!npages)
+			npages = 1;
+
+		for (i = 0; i < npages; i++)
+			*(out_pages++) = pfn_to_page(PHYS_PFN(phys) + i);
+
+		start_index += npages;
+		iova += npages * PAGE_SIZE - page_offset;
 		page_offset = 0;
-		start_index++;
 	}
-	return out_pages;
+	return 0;
 }
 
 /* Continues reading a domain until we reach a discontinuity in the pfns. */
-static void batch_from_domain_continue(struct pfn_batch *batch,
-				       struct iommu_domain *domain,
-				       struct iopt_area *area,
-				       unsigned long start_index,
-				       unsigned long last_index)
+static int batch_from_domain_continue(struct pfn_batch *batch,
+				      struct iommu_domain *domain,
+				      struct iopt_area *area,
+				      unsigned long start_index,
+				      unsigned long last_index)
 {
 	unsigned int array_size = batch->array_size;
+	int rc;
 
 	batch->array_size = batch->end;
-	batch_from_domain(batch, domain, area, start_index, last_index);
+	rc = batch_from_domain(batch, domain, area, start_index, last_index);
 	batch->array_size = array_size;
+	return rc;
 }
 
 /*
@@ -1211,10 +1327,10 @@ static int pfn_reader_fill_span(struct pfn_reader *pfns)
 			return -EINVAL;
 
 		/* The storage_domain cannot change without the pages mutex */
-		batch_from_domain(
-			&pfns->batch, area->storage_domain, area, start_index,
-			min(iopt_area_last_index(area), span->last_used));
-		return 0;
+		return batch_from_domain(&pfns->batch, area->storage_domain,
+					 area, start_index,
+					 min(iopt_area_last_index(area),
+					     span->last_used));
 	}
 
 	user = &pfns->user;
@@ -1694,8 +1810,10 @@ iopt_area_unpin_domain(struct pfn_batch *batch, struct iopt_area *area,
 		       unsigned long *unmapped_end_index,
 		       unsigned long real_last_index)
 {
+	unsigned long batch_last_index;
+	int rc = 0;
+
 	while (start_index <= last_index) {
-		unsigned long batch_last_index;
 
 		if (*unmapped_end_index <= last_index) {
 			unsigned long start =
@@ -1706,9 +1824,11 @@ iopt_area_unpin_domain(struct pfn_batch *batch, struct iopt_area *area,
 				WARN_ON(*unmapped_end_index -
 						batch->total_pfns !=
 					start_index);
-			batch_from_domain(batch, domain, area, start,
-					  last_index);
+			rc = batch_from_domain(batch, domain, area, start,
+					       last_index);
 			batch_last_index = start_index + batch->total_pfns - 1;
+			if (WARN_ON(rc))
+				break;
 		} else {
 			batch_last_index = last_index;
 		}
@@ -1726,10 +1846,13 @@ iopt_area_unpin_domain(struct pfn_batch *batch, struct iopt_area *area,
 		 * batch.
 		 */
 		if (batch_last_index == last_index &&
-		    last_index != real_last_index)
-			batch_from_domain_continue(batch, domain, area,
-						   last_index + 1,
-						   real_last_index);
+		    last_index != real_last_index) {
+			rc = batch_from_domain_continue(batch, domain, area,
+							last_index + 1,
+							real_last_index);
+			if (WARN_ON(rc))
+				break;
+		}
 
 		if (*unmapped_end_index <= batch_last_index) {
 			iopt_area_unmap_domain_range(
@@ -1746,6 +1869,29 @@ iopt_area_unpin_domain(struct pfn_batch *batch, struct iopt_area *area,
 		batch_clear_carry(batch,
 				  *unmapped_end_index - batch_last_index - 1);
 	}
+
+	/*
+	 * A translation failure breaks out of the loop with pfns the batch
+	 * has already read. Flush them through the same unmap/unpin/carry
+	 * sequence a regular iteration would have run, so neither a mapping
+	 * nor a pin is left behind for those pages. Any residual carry is
+	 * left for the caller's remaining spans, as usual.
+	 */
+	if (rc) {
+		if (*unmapped_end_index <= batch_last_index) {
+			iopt_area_unmap_domain_range(area, domain,
+						     *unmapped_end_index,
+						     start_index +
+						     batch->total_pfns - 1);
+			*unmapped_end_index = start_index + batch->total_pfns;
+		}
+
+		/* unpin must follow unmap */
+		batch_unpin(batch, pages, 0,
+			    batch_last_index - start_index + 1);
+		batch_clear_carry(batch,
+				  *unmapped_end_index - batch_last_index - 1);
+	}
 }
 
 static void __iopt_area_unfill_domain(struct iopt_area *area,
@@ -2139,6 +2285,8 @@ static int iopt_pages_fill_from_domain(struct iopt_pages *pages,
 				       unsigned long last_index,
 				       struct page **out_pages)
 {
+	int rc;
+
 	while (start_index != last_index + 1) {
 		unsigned long domain_last;
 		struct iopt_area *area;
@@ -2148,9 +2296,12 @@ static int iopt_pages_fill_from_domain(struct iopt_pages *pages,
 			return -EINVAL;
 
 		domain_last = min(iopt_area_last_index(area), last_index);
-		out_pages = raw_pages_from_domain(area->storage_domain, area,
-						  start_index, domain_last,
-						  out_pages);
+		rc = raw_pages_from_domain(area->storage_domain, area,
+					   start_index, domain_last,
+					   out_pages);
+		if (rc)
+			return rc;
+		out_pages += domain_last - start_index + 1;
 		start_index = domain_last + 1;
 	}
 	return 0;
@@ -2221,8 +2372,11 @@ int iopt_pages_fill_xarray(struct iopt_pages *pages, unsigned long start_index,
 
 		if (span.is_used == 2) {
 			cur_pages = out_pages + (span.start_used - start_index);
-			iopt_pages_fill_from_domain(pages, span.start_used,
-						    span.last_used, cur_pages);
+			rc = iopt_pages_fill_from_domain(pages, span.start_used,
+							 span.last_used,
+							 cur_pages);
+			if (rc)
+				goto out_clean_xa;
 			rc = pages_to_xarray(&pages->pinned_pfns,
 					     span.start_used, span.last_used,
 					     cur_pages);
-- 
2.43.7


