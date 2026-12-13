Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19843606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 23:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LravtcB8;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=oU8WWgbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oKj+vzc3Z5Gu6ZxRSgGgrudCo5LmqZNK4uzLNxRqViI=; b=LravtcB88YvaYC
	wGfLLEgmmo3p5sCShWP40gZYzVHzN4DglL3F6HxzhB8F9qZmqOOihYBO6L9q+0QS4E6p6Spine6tr
	7cLXiqHU488dEYS2xrcA6Ju1tO2f9HR5W6cxIpfZxC4GiHvsi0s5HnjbW8noKNJwVyCdNZ2gBSo27
	Sus+wOCPgd2sV+5UlH7wFFDHcircPonOjG47Hq3MbeE62wSryTtdwdxGfVvHxXVTb9CsCeqIUxpv4
	fNUr8dv2/wtGr54U/EQEnj28kim9+yWtVLig4jbpj1jGIXIlNosFquqjuHluVKsBLImle4EXqE/20
	CXKTQk6a/wmze0SRabxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsm1-00000005pxo-3lkh;
	Sun, 13 Dec 2026 23:14:33 +0000
Received: from mxd-2-a0e.seznam.cz ([2a02:598:64:8a00::1000:a0e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcslv-00000005puB-0fhZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 23:14:28 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-ds4h6
	(smtpc-mxd-6df5d499bc-ds4h6 [2a02:598:64:8a00::1000:a0e])
	id 2c398096d2cd323c2cb70e8e;
	Mon, 14 Dec 2026 00:14:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203652; bh=oKj+vzc3Z5Gu6ZxRSgGgrudCo5LmqZNK4uzLNxRqViI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=oU8WWgbSvlDWubkNyHi1XB+mJI9zwt7qmzTxn0wIRCWOUZ4FZjJoxJYhW2keYFu9r
	 Boc059TTyQtD3mn6gtqyoCfjydN0ITSdXDd1b3biNg9ytjYmsOKsxBWbqFFdInmGT/
	 9UQzEni5QlO0BqNhnfCRkWApFx223dxPevhF7mf/pEfKbOKvogCX431sJuck9uvBja
	 EIhCSpUO8U9Z8IdMFa5YxvKtZq6RU4PG4S1Eb6sec3vLn1dhoOwQvqydTSpZCV+0hx
	 xOX/dRaDg+/AqtvO0ic+lepjSYUrHpbU5yW29EeoGr8kPxNdiXMijEoEgK4BPGEejb
	 vf5cdXL5s39uQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 717c48e1-e8a0-463b-a3e4-0deea435f2b7;
	Mon, 14 Dec 2026 00:14:10 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/6] crypto: mxs-dcp - Do not map the bounce buffers for each transfer
Date: Mon, 14 Dec 2026 00:11:29 +0100
Message-ID: <20261213231310.397182-4-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_151427_346056_26FBFB06 
X-CRM114-Status: GOOD (  21.66  )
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

Allocate the descriptors, the payloads and the input buffers, which the
CPU mostly writes, as coherent memory. As reading uncached memory is
slow, allocate the output buffer of the AES channel once as non-coherent
memory, which is synchronized for the length of each transfer only, and
copy the digest from the coherent memory at once.

This also removes the error handling of the mappings and the manual
alignment of the coherent block.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 136 +++++++++++++++------------------------
 1 file changed, 52 insertions(+), 84 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 0034be2be359..25d3e5c1862d 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -28,8 +28,6 @@
 #define DCP_BUF_SZ	PAGE_SIZE
 #define DCP_SHA_PAY_SZ  64
 
-#define DCP_ALIGNMENT	64
-
 /*
  * Null hashes to align with hw behavior on imx6sl and ull
  * these are flipped for consistency with hw output
@@ -59,7 +57,6 @@ struct dcp_dma_desc {
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_BUF_SZ];
-	uint8_t			aes_out_buf[DCP_BUF_SZ];
 	uint8_t			sha_in_buf[DCP_BUF_SZ];
 	uint8_t			sha_out_buf[DCP_SHA_PAY_SZ];
 
@@ -75,6 +72,9 @@ struct dcp {
 	uint32_t			caps;
 
 	struct dcp_coherent_block	*coh;
+	dma_addr_t			coh_phys;
+	uint8_t				*aes_out_buf;
+	dma_addr_t			aes_out_phys;
 
 	struct completion		completion[DCP_MAX_CHANS];
 	spinlock_t			lock[DCP_MAX_CHANS];
@@ -173,20 +173,19 @@ static struct dcp *global_sdcp;
 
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
 
@@ -194,7 +193,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 	writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
 
 	/* Load the DMA descriptor. */
-	writel(desc_phys, sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
+	writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
 
 	/* Increment the semaphore to start the DMA transfer. */
 	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
@@ -214,8 +213,6 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 		return -EINVAL;
 	}
 
-	dma_unmap_single(sdcp->dev, desc_phys, sizeof(*desc), DMA_TO_DEVICE);
-
 	return 0;
 }
 
@@ -225,7 +222,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 			   struct skcipher_request *req, int init)
 {
-	dma_addr_t key_phys, src_phys, dst_phys;
+	dma_addr_t key_phys;
 	struct dcp *sdcp = global_sdcp;
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
@@ -233,31 +230,13 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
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
@@ -288,25 +267,21 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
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
 
@@ -324,7 +299,7 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 
 	const int out_off = DCP_BUF_SZ;
 	uint8_t *in_buf = sdcp->coh->aes_in_buf;
-	uint8_t *out_buf = sdcp->coh->aes_out_buf;
+	uint8_t *out_buf = sdcp->aes_out_buf;
 
 	uint32_t dst_off = 0;
 	uint8_t *src_buf = NULL;
@@ -607,21 +582,12 @@ static int mxs_dcp_paes_init_tfm(struct crypto_skcipher *tfm)
 static int mxs_dcp_run_sha(struct ahash_request *req)
 {
 	struct dcp *sdcp = global_sdcp;
-	int ret;
 
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
 	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
 
-	dma_addr_t digest_phys = 0;
-	dma_addr_t buf_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_in_buf,
-					     DCP_BUF_SZ, DMA_TO_DEVICE);
-
-	ret = dma_mapping_error(sdcp->dev, buf_phys);
-	if (ret)
-		return ret;
-
 	/* Fill in the DMA descriptor. */
 	desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
 		    MXS_DCP_CONTROL0_INTERRUPT |
@@ -631,7 +597,7 @@ static int mxs_dcp_run_sha(struct ahash_request *req)
 
 	desc->control1 = actx->alg;
 	desc->next_cmd_addr = 0;
-	desc->source = buf_phys;
+	desc->source = dcp_phys(sdcp, sdcp->coh->sha_in_buf);
 	desc->destination = 0;
 	desc->size = actx->fill;
 	desc->payload = 0;
@@ -646,32 +612,16 @@ static int mxs_dcp_run_sha(struct ahash_request *req)
 			(actx->alg == MXS_DCP_CONTROL1_HASH_SELECT_SHA1) ?
 			sha1_null_hash : sha256_null_hash;
 		memcpy(sdcp->coh->sha_out_buf, sha_buf, halg->digestsize);
-		ret = 0;
-		goto done_run;
+		return 0;
 	}
 
 	/* Set HASH_TERM bit for last transfer block. */
 	if (rctx->fini) {
-		digest_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_out_buf,
-					     DCP_SHA_PAY_SZ, DMA_FROM_DEVICE);
-		ret = dma_mapping_error(sdcp->dev, digest_phys);
-		if (ret)
-			goto done_run;
-
 		desc->control0 |= MXS_DCP_CONTROL0_HASH_TERM;
-		desc->payload = digest_phys;
+		desc->payload = dcp_phys(sdcp, sdcp->coh->sha_out_buf);
 	}
 
-	ret = mxs_dcp_start_dma(actx);
-
-	if (rctx->fini)
-		dma_unmap_single(sdcp->dev, digest_phys, DCP_SHA_PAY_SZ,
-				 DMA_FROM_DEVICE);
-
-done_run:
-	dma_unmap_single(sdcp->dev, buf_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
-
-	return ret;
+	return mxs_dcp_start_dma(actx);
 }
 
 static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
@@ -685,7 +635,7 @@ static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
 	struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
 
 	uint8_t *in_buf = sdcp->coh->sha_in_buf;
-	uint8_t *out_buf = sdcp->coh->sha_out_buf;
+	uint8_t digest[SHA256_DIGEST_SIZE];
 
 	struct scatterlist *src;
 
@@ -739,8 +689,9 @@ static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
 		actx->fill = 0;
 
 		/* For some reason the result is flipped */
+		memcpy(digest, sdcp->coh->sha_out_buf, halg->digestsize);
 		for (i = 0; i < halg->digestsize; i++)
-			req->result[i] = out_buf[halg->digestsize - i - 1];
+			req->result[i] = digest[halg->digestsize - i - 1];
 	}
 
 	return 0;
@@ -1066,6 +1017,15 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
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
@@ -1107,13 +1067,21 @@ static int mxs_dcp_probe(struct platform_device *pdev)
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


