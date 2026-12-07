Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4873606C64C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYL6uUmL;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k4Y7Bu2h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D8cqKhfr2NB0fGwuy9S1W4lgyADUteW95Ag9dWYTJVc=; b=sYL6uUmLNm/vqR
	ENSHR6Hzew7YWe58I9ia9iIf7Le+/OsXL9ILbqtkQGdgSkKiJxZRgDPMCb/iJJWPtWnAmGVWCwjI5
	DypXqiGjO876cqHNrVyERoCpwG3JD6tHiBcqkXI/pq6nqrd7jnF7545vQ/9u3hPK/R7ckCWYas2Ct
	7H/EAVSWyR8s6yS3Rq1iEc7wrnGDcaRzuQ6fX2W8jTxGE/3svsc2TZX7UTyO1G3DliBnaaAV12qL9
	VzkduclNcs88zlhl4X469e9yRq7UMyUUIA6a1NI9gbh4y7a9BW904FkA9I+XT3uNqpUs98rRAuOvI
	slnNisdcLI8y98DSuNWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXMH-00000005S9N-2FSz;
	Mon, 07 Dec 2026 11:58:17 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXM1-00000005Rab-163g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:58:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=D8cqKhfr2NB0fGwuy9S1W4lgyADUteW95Ag9dWYTJVc=;
	b=k4Y7Bu2hTIwOntmmvdyHXjQMwfMBYHbUoSLM7XLOM5G3n1VFodlYRHMu5YlYLaEHB+CzBS69vhjYnsRQklKvRliBeIy8+7uACEbLYF3Vy+cJctgJluIgFMdzCMVUz8ro0VtAB1XOcyvWdam48vCTuvp4M7kcaYdpthgzVQ2ZgjQ=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuH5_1796644674;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuH5_1796644674 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:55 +0800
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
Subject: [PATCH v4 23/33] iommu/vsi-iommu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:41 +0800
Message-ID: <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_035801_571782_7F68C0E5 
X-CRM114-Status: GOOD (  12.47  )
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

Implement iova_to_phys_length for vsi IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/vsi-iommu.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index f0963e0406c7..f6cf47eda465 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -290,14 +290,18 @@ static struct iommu_domain *vsi_iommu_domain_alloc_paging(struct device *dev)
 	return NULL;
 }
 
-static phys_addr_t vsi_iommu_iova_to_phys(struct iommu_domain *domain,
-					  dma_addr_t iova)
+static phys_addr_t
+vsi_iommu_iova_to_phys_length(struct iommu_domain *domain,
+			      dma_addr_t iova, dma_addr_t last_iova,
+			      size_t *mapped_length)
 {
 	struct vsi_iommu_domain *vsi_domain = to_vsi_domain(domain);
-	phys_addr_t pt_phys, phys = 0;
+	phys_addr_t pt_phys, phys;
 	unsigned long flags;
 	u32 dte, pte;
 	u32 *page_table;
+	u32 offset = vsi_iova_page_offset(iova);
+	bool found = false;
 
 	spin_lock_irqsave(&vsi_domain->lock, flags);
 	dte = vsi_domain->dt[vsi_iova_dte_index(iova)];
@@ -310,10 +314,22 @@ static phys_addr_t vsi_iommu_iova_to_phys(struct iommu_domain *domain,
 	if (!vsi_pte_is_page_valid(pte))
 		goto unlock;
 
-	phys = vsi_pte_page_address(pte) + vsi_iova_page_offset(iova);
+	phys = vsi_pte_page_address(pte) + offset;
+	found = true;
 
 unlock:
 	spin_unlock_irqrestore(&vsi_domain->lock, flags);
+	if (!found)
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * The reported length is measured from @iova to the end of the
+	 * page, clamped to @last_iova.
+	 */
+	if (mapped_length)
+		*mapped_length = min_t(size_t, SPAGE_SIZE - offset,
+				       last_iova - iova + 1);
+
 	return phys;
 }
 
@@ -667,7 +683,7 @@ static const struct iommu_ops vsi_iommu_ops = {
 		.attach_dev		= vsi_iommu_attach_device,
 		.map_pages		= vsi_iommu_map,
 		.unmap_pages		= vsi_iommu_unmap,
-		.iova_to_phys		= vsi_iommu_iova_to_phys,
+		.iova_to_phys_length	= vsi_iommu_iova_to_phys_length,
 		.free			= vsi_iommu_domain_free,
 	}
 };
-- 
2.43.7


