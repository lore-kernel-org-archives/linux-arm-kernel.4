Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11CA606A321
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 12:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyeU4p8Y;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=Xq82Nh1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LFtdIJDeMcPpIPfnoWzTdQhs5NcWOyCPXHx8oKLK6pc=; b=WyeU4p8YuLZ5Dl
	D4QdzNaxJOJGHRRDdCcLZ+OZh8ibPhRbCex9glcE56200ThC0pJPyZKNs/MhhilSgogacVEBlFtn5
	wx7k5zCD4WZ9m8I7eBKzNh41Ehl7hjTRpx4I4liNJPUoNrktnflP8QyWvubQfLDS7H4KYzs6S0sRz
	PkuKopi66ckd4L5R8Iaq+5H7jdYL8qaFI+pZEGXs0MZkukIJVBP7KK2iF/1ozD1MgBODYgcdzzhGh
	PTLhdUUrEIKGuO77oHkihSxtmSqFT76TMQ/Ua/4hms0mLQ0suON1DQD5XGYJDICVmQP6JjpU8LA6n
	Kb9MMzKmhCc94NicMP7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4n6-0000000GOJN-2eOl;
	Fri, 25 Dec 2026 12:53:00 +0000
Received: from mxd-3-713.seznam.cz ([2a02:598:96:8a00::1200:713])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4n2-0000000GOGT-2yGi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 12:52:59 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 07177c6ff9e3cec50799f277;
	Fri, 25 Dec 2026 13:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203165; bh=LFtdIJDeMcPpIPfnoWzTdQhs5NcWOyCPXHx8oKLK6pc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=Xq82Nh1FJxGN6BQItiPcIB22/K5RwtIXJw19DvOy9hO8OZKQufCUaCTThdTB6+n/T
	 HJJGwTTQMIDbn7bTR06FiTDrk+EpGbrRdV+PHVvADb/gp4oD0AKuIGnvuBr8o1rbgj
	 H4mfnMS065Z3Vrgj3unDEb/bBrf9RrLZ5fx39EO4ujlHORumCmR+J1bMIim8IZvncJ
	 qbSLWBNdUGnXUsGwuJ4FijRJRk3A6ktFrgpGnxZ/ZyJt2K4fP38TTTOVdMpDBpH7vi
	 bZxqnIXJmBOv5kGm1aIaoNxkkHDeGfcF7bnpKe9hOj2N+9wk8CbqTNAX+p4uh2GWTu
	 ALs/Dp4+tF/MA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0f5b1143-0964-49ee-b909-eede8fd76bb4;
	Fri, 25 Dec 2026 13:52:06 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/6] crypto: mxs-dcp - Do not map the bounce buffers for each transfer
Date: Fri, 25 Dec 2026 13:48:35 +0100
Message-ID: <20261225124926.3025114-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_045256_903232_70C1D599 
X-CRM114-Status: GOOD (  19.62  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The descriptor, the payload and the bounce buffers are mapped and
unmapped for each transfer, so the cache lines of the whole 4 KB bounce
buffers are cleaned or invalidated for every transfer, even if only a
single block is processed.

Allocate the descriptors, the payload and the input buffer, which the
CPU mostly writes, as coherent memory. As reading uncached memory is
slow, allocate the output buffer once as non-coherent memory, which is
synchronized for the length of each transfer only.

This also removes the error handling of the mappings and the manual
alignment of the coherent block.

Measured on i.MX6ULL with one request in flight (throughput and CPU
time per request):

                   before               after
  AES-CBC 1424 B   24.1 MB/s, 30.0 us   27.0 MB/s, 23.8 us
  AES-CBC 4096 B   35.2 MB/s, 35.5 us   37.1 MB/s, 29.4 us

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 98 ++++++++++++++++++----------------------
 1 file changed, 45 insertions(+), 53 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 18587da454e1..0e9eb81ac8a3 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -24,8 +24,6 @@
 #define DCP_MAX_CHANS	4
 #define DCP_BUF_SZ	PAGE_SIZE
 
-#define DCP_ALIGNMENT	64
-
 /* DCP DMA descriptor. */
 struct dcp_dma_desc {
 	uint32_t	next_cmd_addr;
@@ -41,7 +39,6 @@ struct dcp_dma_desc {
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_BUF_SZ];
-	uint8_t			aes_out_buf[DCP_BUF_SZ];
 
 	uint8_t			aes_key[2 * AES_KEYSIZE_128];
 
@@ -55,6 +52,9 @@ struct dcp {
 	uint32_t			caps;
 
 	struct dcp_coherent_block	*coh;
+	dma_addr_t			coh_phys;
+	uint8_t				*aes_out_buf;
+	dma_addr_t			aes_out_phys;
 
 	struct completion		completion[DCP_MAX_CHANS];
 	spinlock_t			lock[DCP_MAX_CHANS];
@@ -137,20 +137,19 @@ static struct dcp *global_sdcp;
 
 #define MXS_DCP_CONTROL1_KEY_SELECT_SHIFT	8
 
+/* DMA address of a member of the coherent block. */
+static dma_addr_t dcp_phys(struct dcp *sdcp, void *p)
+{
+	return sdcp->coh_phys + ((uint8_t *)p - (uint8_t *)sdcp->coh);
+}
+
 static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 {
-	int dma_err;
 	struct dcp *sdcp = global_sdcp;
 	const int chan = actx->chan;
 	uint32_t stat;
 	unsigned long ret;
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
-	dma_addr_t desc_phys = dma_map_single(sdcp->dev, desc, sizeof(*desc),
-					      DMA_TO_DEVICE);
-
-	dma_err = dma_mapping_error(sdcp->dev, desc_phys);
-	if (dma_err)
-		return dma_err;
 
 	reinit_completion(&sdcp->completion[chan]);
 
@@ -158,7 +157,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 	writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
 
 	/* Load the DMA descriptor. */
-	writel(desc_phys, sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
+	writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
 
 	/* Increment the semaphore to start the DMA transfer. */
 	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
@@ -178,8 +177,6 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 		return -EINVAL;
 	}
 
-	dma_unmap_single(sdcp->dev, desc_phys, sizeof(*desc), DMA_TO_DEVICE);
-
 	return 0;
 }
 
@@ -189,7 +186,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 			   struct skcipher_request *req, int init)
 {
-	dma_addr_t key_phys, src_phys, dst_phys;
+	dma_addr_t key_phys;
 	struct dcp *sdcp = global_sdcp;
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
@@ -197,31 +194,13 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 	int ret;
 
 	if (key_referenced)
-		key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key + AES_KEYSIZE_128,
-					  AES_KEYSIZE_128, DMA_TO_DEVICE);
+		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key + AES_KEYSIZE_128);
 	else
-		key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key,
-					  2 * AES_KEYSIZE_128, DMA_TO_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, key_phys);
-	if (ret)
-		return ret;
-
-	src_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_in_buf,
-				  DCP_BUF_SZ, DMA_TO_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, src_phys);
-	if (ret)
-		goto err_src;
-
-	dst_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_out_buf,
-				  DCP_BUF_SZ, DMA_FROM_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, dst_phys);
-	if (ret)
-		goto err_dst;
+		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key);
 
 	if (actx->fill % AES_BLOCK_SIZE) {
 		dev_err(sdcp->dev, "Invalid block size!\n");
-		ret = -EINVAL;
-		goto aes_done_run;
+		return -EINVAL;
 	}
 
 	/* Fill in the DMA descriptor. */
@@ -252,25 +231,21 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 		desc->control1 |= sdcp->coh->aes_key[0] << MXS_DCP_CONTROL1_KEY_SELECT_SHIFT;
 
 	desc->next_cmd_addr = 0;
-	desc->source = src_phys;
-	desc->destination = dst_phys;
+	desc->source = dcp_phys(sdcp, sdcp->coh->aes_in_buf);
+	desc->destination = sdcp->aes_out_phys;
 	desc->size = actx->fill;
 	desc->payload = key_phys;
 	desc->status = 0;
 
+	/* Only the used part of the output buffer is synchronized. */
+	dma_sync_single_for_device(sdcp->dev, sdcp->aes_out_phys, actx->fill,
+				   DMA_FROM_DEVICE);
+
 	ret = mxs_dcp_start_dma(actx);
 
-aes_done_run:
-	dma_unmap_single(sdcp->dev, dst_phys, DCP_BUF_SZ, DMA_FROM_DEVICE);
-err_dst:
-	dma_unmap_single(sdcp->dev, src_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
-err_src:
-	if (key_referenced)
-		dma_unmap_single(sdcp->dev, key_phys, AES_KEYSIZE_128,
-				 DMA_TO_DEVICE);
-	else
-		dma_unmap_single(sdcp->dev, key_phys, 2 * AES_KEYSIZE_128,
-				 DMA_TO_DEVICE);
+	dma_sync_single_for_cpu(sdcp->dev, sdcp->aes_out_phys, actx->fill,
+				DMA_FROM_DEVICE);
+
 	return ret;
 }
 
@@ -288,7 +263,7 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 
 	const int out_off = DCP_BUF_SZ;
 	uint8_t *in_buf = sdcp->coh->aes_in_buf;
-	uint8_t *out_buf = sdcp->coh->aes_out_buf;
+	uint8_t *out_buf = sdcp->aes_out_buf;
 
 	uint32_t dst_off = 0;
 	uint8_t *src_buf = NULL;
@@ -662,6 +637,15 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void mxs_dcp_free_out_buf(void *data)
+{
+	struct dcp *sdcp = data;
+
+	dma_free_noncoherent(sdcp->dev, DCP_BUF_SZ,
+			     sdcp->aes_out_buf, sdcp->aes_out_phys,
+			     DMA_FROM_DEVICE);
+}
+
 static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -708,13 +692,21 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		return ret;
 
 	/* Allocate coherent helper block. */
-	sdcp->coh = devm_kzalloc(dev, sizeof(*sdcp->coh) + DCP_ALIGNMENT,
-				   GFP_KERNEL);
+	sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
+					&sdcp->coh_phys, GFP_KERNEL);
 	if (!sdcp->coh)
 		return -ENOMEM;
 
-	/* Re-align the structure so it fits the DCP constraints. */
-	sdcp->coh = PTR_ALIGN(sdcp->coh, DCP_ALIGNMENT);
+	/* The output buffer is synchronized for each transfer. */
+	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_BUF_SZ,
+						  &sdcp->aes_out_phys,
+						  DMA_FROM_DEVICE, GFP_KERNEL);
+	if (!sdcp->aes_out_buf)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, mxs_dcp_free_out_buf, sdcp);
+	if (ret)
+		return ret;
 
 	/* DCP clock is optional, only used on some SOCs */
 	sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
-- 
2.43.0


