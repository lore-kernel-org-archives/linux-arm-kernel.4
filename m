Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16229606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5jzW2ac
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:To:From:Date:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IhzLNEXeDDbiAevTi9+eN7jpJb+dzhy5dKpL2zvb1GA=; b=k5jzW2acdBf66b9cWV26WueWxJ
	oyWvdiEWdJ2BqbpB2yzTF+q09hNG8LxTURNI/o+DHW11ZsHlmfX2gmFkOpqAAOVHOSUsjvCB0u5Cb
	m1TcNt55Oq2E2qJ4HojSumOvzDfvUYcX6qUmh1Azm/DaPhvUJTPFgA5hZAVqO+H5pyFur2J4t82Am
	/tkWx1ryP3GfvvS6Qok8IeUbvgDNlAJaA4856nLemxHy9R0Bml6xvHNnUSA7/NQhCUFzBPq+lNGOa
	xruRswsG5FkL/TkhUaCQi94kPcpX5nyTRip65avfQJ9F5Zy4hAgUdlzNmwUjTD2HpYOjDt3QAFzTS
	ozdS6f3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ0x-0000000HMpW-3nGk;
	Sat, 26 Dec 2026 11:32:43 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ0u-0000000HMp8-46cM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:32:42 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.3)
	(envelope-from <daniel@makrotopia.org>)
	id 1xhQ0q-000000000M4-0Fhk;
	Sat, 26 Dec 2026 11:32:36 +0000
Date: Sat, 26 Dec 2026 11:32:33 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: [PATCH] dmaengine: sun6i-dma: Set the DMA mask to the address width
Message-ID: <60c21975d903a4db8bb208934bebe8627efe2afb.1798166339.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_033241_056773_1732ECF2 
X-CRM114-Status: GOOD (  14.18  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A100 and A733 configurations, used by the A100, D1, H616, A523 and
A733, write the high bits of the source and destination addresses into
the para word of each LLI, but the driver never sets a DMA mask. The
device keeps the default 32-bit mask, so every buffer above 4 GiB is
bounced through swiotlb, which maps at most 256 KiB at once
(IO_TLB_SEGSIZE slots of 2 KiB). On the Orange Pi 4 Pro, whose RAM
extends above 4 GiB, SPI NOR reads with larger buffers fail with -EIO.

Set the streaming mask to 32 bits plus the width of the narrower high
address field: GENMASK(17, 16) and GENMASK(19, 18) give 34 bits,
GENMASK(13, 11) and GENMASK(17, 15) give 35 bits, and configurations
without the fields stay at 32 bits. The coherent mask stays at its
32-bit default, which keeps the LLIs reachable through the 32-bit link
address the driver programs.

Fixes: ec31c5c59492 ("dmaengine: sun6i: Add support for 34-bit physical addresses")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Tool use: the cause analysis and the patch were produced with an AI
coding assistant (Claude Code). One session traced the failing SPI NOR
reads on the Orange Pi 4 Pro to swiotlb bouncing; this one was asked to
let the driver declare its address width. The widths are taken from the
high address field masks in the driver. Compile-tested for arm64
(defconfig, W=1). Tested on the Orange Pi 4 Pro (A733, 4 GiB of RAM,
1 GiB of it above 4 GiB) on 6.18.68: full-chip SPI NOR reads with
512 KiB and 1 MiB buffers, which failed with -EIO before, now complete
and match.
---
 drivers/dma/sun6i-dma.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 3b849833e08f4..c274de5c7c9aa 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1386,6 +1386,14 @@ static const struct of_device_id sun6i_dma_match[] = {
 };
 MODULE_DEVICE_TABLE(of, sun6i_dma_match);
 
+static u64 sun6i_dma_addr_mask(const struct sun6i_dma_config *cfg)
+{
+	unsigned int src_bits = hweight32(cfg->src_high_addr_mask);
+	unsigned int dst_bits = hweight32(cfg->dst_high_addr_mask);
+
+	return DMA_BIT_MASK(32 + min(src_bits, dst_bits));
+}
+
 static int sun6i_dma_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -1441,6 +1449,12 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 
 	dma_set_max_seg_size(&pdev->dev, SZ_32M - 1);
 
+	ret = dma_set_mask(&pdev->dev, sun6i_dma_addr_mask(sdc->cfg));
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to set DMA mask\n");
+		return ret;
+	}
+
 	dma_cap_set(DMA_PRIVATE, sdc->slave.cap_mask);
 	dma_cap_set(DMA_MEMCPY, sdc->slave.cap_mask);
 	dma_cap_set(DMA_SLAVE, sdc->slave.cap_mask);

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

