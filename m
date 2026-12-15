Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5D0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MWVad3PY;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RQb2rOLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Waf20n7l6Ft8oRmgFqE0tPuP/2+Xs99zBpIGYk+Nnfo=; b=MWVad3PYQjqMfz
	IOE5vHcS4JC1DgrEutCbPqmhxBXJ82ewNaAlP5sMkku2i8nvL02j1zULB8FEpH43ZGQ/GyrJ9bn18
	cUngvB3j1O82J3ELSCfJJcomH0rG+1/KGFVyB7QGx8+NbWVz17korRxJ6oZjUXCC0dFsl7xDGfsR7
	kGQjYfA7iA+k+w1agjSmEL2qfDmUz9EtDaZlRPoruh5W0ZwwtHBJiuNOUt+vMb0js/P3gmV1Cl2ol
	UlLARxuN6HT8x6UFvkO3aqCT22SAc3IoJyUYmTK5cf09qCu7ZEvEOwU5xVqORGBfxfReBzEbj261L
	jxLJM8b21KUl7LdREHPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbET-0000000BkQL-3200;
	Tue, 15 Dec 2026 22:42:53 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEG-0000000BkH7-2wFx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:43 +0000
Received: from abreu (ip-095-090-245-083.vkd79.pools.vodafone-ip.de [95.90.245.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id A92004C5E4F282;
	Tue, 15 Dec 2026 23:41:32 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ajay Kumar <ajaykumar.rs1989@gmail.com>,
	iommu@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [RFC PATCH 1/2] media: s5p-mfc: Put the firmware right above the reserved IOVAs
Date: Tue, 15 Dec 2026 23:41:19 +0100
Message-ID: <af8891db7a59507fc71b94b4a954de82f3a98b7a.1797372665.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
References: <cover.1797370235.git.pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797374494; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=Waf20n7l6Ft8oRmgFqE0tPuP/2+Xs99zBpIGYk+Nnfo=; 
	b=RQb2rOLfAjA1gAlDjVTmcM94Y68bczjVEwRixBd9LToK+EBA8oKlU3qOi70U4HVLRHKE83ywpL9q
	TQkWn0C+CgnVpjo+6DiQS5DygUfxoJvJ2KxwHmmGjUUT/3ikLbm9e+oMz6i+EQBhZMZEuZtw7emQRZ
	jHgjOrmvHIN5Re5qkKfYbO3Iwg+AcKzROW43fvzalhcVaGGCN6Ci68EVcMzrs8lU1aLwincQGlxfEz
	e3KAHY55c/EZi+uQ27b9FR51B2Vvxq3PLDeEOkqppT2SJm2F8cXecXOs6uUiZXy/kkAYTRlFWuyYFX
	Y9yFByZwZjtdlunSv0JJDMg8HRGOioLQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144240_910495_E27C4725 
X-CRM114-Status: GOOD (  20.64  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MFC firmware rejects buffers below its own base address. With the
ARM DMA-IOMMU glue code, the first allocation of the device, the block
for the firmware and the context buffers, got the lowest IOVA, so every
later buffer was above it. The generic IOMMU-DMA code, used on arm64,
allocates IOVAs from the top downwards, so the firmware block gets the
highest IOVA and every buffer lies below it. On the Exynos7885 (MFC
v11), the firmware then fails parsing the first stream header with error
0x37 (the firmware image contains the string "Illegal address"):

    s5p_mfc_set_dec_stream_buffer_v6:594: inst_no: 0, buf_addr: 0xfbfc0000,
    buf_size: 0x000029f3 (10739)
    s5p_mfc_init_decode_v6:1759: InstNo: 0/3
    s5p_mfc_init_decode_v6:1761: BUFs: fbfc0000 fbfc0000 fbfc0000
    s5p_mfc_cmd_host2risc_v6:19: Issue the command: 3
    s5p_mfc_irq:672: Int reason: 32 (err: 00000037)

(the firmware block was at 0xfc000000). Putting the block at the bottom
through a small coherent DMA mask alone does not help: the allocator
goes on downwards from its last allocation, and the next buffer lands
right below the block (the first line is a debug print):

    s5p-mfc 12c30000.codec: TEST iova mode 1: 64 MiB firmware block at 0x0000000004000000
    s5p_mfc_set_dec_stream_buffer_v6:601: inst_no: 0, buf_addr: 0x03e00000,
    s5p_mfc_irq:681: Int reason: 32 (err: 00000037)

DMA_ATTR_LOW_ADDRESS, proposed in 2020 and 2022 [1][2], was rejected,
as a driver with such constraints should not rely on the order of a
generic allocator. The vendor kernel gives the MFC the IOVAs from
0x10000000 up and puts the firmware there.

Let the device tree reserve the IOVAs below the firmware with
iommu-addresses, which the IOMMU-DMA code never hands out, and allocate
the firmware block with a coherent DMA mask ending right above the
reservation, so it lands at its end, and every other buffer above it.
Without such a reservation nothing changes.

Tested on a Samsung Galaxy Tab A 10.1 (SM-T510, Exynos7885, MFC v11.2,
firmware 2019-02-08) with ffmpeg 9.1 (v4l2m2m): the firmware block is at
0x10000000, all buffers are below 0x80000000, and H.264, HEVC, VP8 and
VP9 decode bit-exact with the software decoders; encoding works.

Link: https://lore.kernel.org/all/20200925141218.13550-9-m.szyprowski@samsung.com/ [1]
Link: https://lore.kernel.org/all/20220511121544.5998-1-ajaykumar.rs@samsung.com/ [2]
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with an LLM (Claude Code, claude-opus-5-5), see the cover
    letter.

 .../media/platform/samsung/s5p-mfc/s5p_mfc.c  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
index bdd32fb81505e..6d63853da7586 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iommu.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/sched.h>
@@ -1227,10 +1228,41 @@ static void s5p_mfc_unconfigure_2port_memory(struct s5p_mfc_dev *mfc_dev)
 	vb2_dma_contig_clear_max_seg_size(mfc_dev->mem_dev[BANK_R_CTX]);
 }
 
+/*
+ * The firmware rejects buffers below its base address. If the IOVAs from 0
+ * up are reserved for the device, return where the reservation ends, so the
+ * firmware can go there and every other buffer comes above it.
+ */
+static dma_addr_t s5p_mfc_iova_base(struct device *dev)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	dma_addr_t base = 0;
+	bool grown;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	do {
+		grown = false;
+		list_for_each_entry(region, &resv_regions, list) {
+			if (region->type != IOMMU_RESV_RESERVED ||
+			    region->start > base ||
+			    region->start + region->length <= base)
+				continue;
+			base = region->start + region->length;
+			grown = true;
+		}
+	} while (grown);
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return base;
+}
+
 static int s5p_mfc_configure_common_memory(struct s5p_mfc_dev *mfc_dev)
 {
 	struct device *dev = &mfc_dev->plat_dev->dev;
 	unsigned long mem_size = SZ_4M;
+	dma_addr_t iova_base = 0;
+	u64 mask;
 
 	if (IS_ENABLED(CONFIG_DMA_CMA) || exynos_is_iommu_available(dev))
 		mem_size = SZ_8M;
@@ -1242,8 +1274,15 @@ static int s5p_mfc_configure_common_memory(struct s5p_mfc_dev *mfc_dev)
 	if (!mfc_dev->mem_bitmap)
 		return -ENOMEM;
 
+	/* Limit the firmware block to the IOVAs right above the reservation */
+	mask = dev->coherent_dma_mask;
+	if (exynos_is_iommu_available(dev))
+		iova_base = s5p_mfc_iova_base(dev);
+	if (iova_base)
+		dma_set_coherent_mask(dev, iova_base + mem_size - 1);
 	mfc_dev->mem_virt = dma_alloc_coherent(dev, mem_size,
 					       &mfc_dev->mem_base, GFP_KERNEL);
+	dma_set_coherent_mask(dev, mask);
 	if (!mfc_dev->mem_virt) {
 		bitmap_free(mfc_dev->mem_bitmap);
 		dev_err(dev, "failed to preallocate %ld MiB for the firmware and context buffers\n",
-- 
2.56.1


