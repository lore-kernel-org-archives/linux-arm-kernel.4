Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5297A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SjOKZJb8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=nTxWNpsR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaTYCgg8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=; b=SjOKZJb8Bnpfuf
	Z2EIM+K5KfBSG9bK4GuXXIoXGR+SoHdVawEr7vrDPoSW/ILR7iNNMZStzlmQa5ju2gx4cJwUoUEHe
	hpUc968FQapaFaEL9GdRTLmjinP4WUMXaOJH0Uduot9ZkP/lr163j7PNDk93aMQe9ar3vwuff2TRh
	mR9uhC4AAywFttcSUqTp2TyxLFiLEnyIrGM80Klp5y5xNYXUT71GK0ogYTxpMKHL3QWrPlGMwp+qU
	JulRZ7YHpClTmZ+H1KNQ00jcecd7pYg4ByqYxuERwzuN4DnydXA0XQjE6Or/6naXKEVSGnB8Frn0A
	0PqzuqrLf3tX4be9RCcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIv-0000000B560-2PcB;
	Wed, 02 Dec 2026 10:11:13 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000B4rB-1Vml
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=; b=nTxWNpsRWMGb8s4DWV4Et9kAuW
	sZek1xdzF4qF/OmApLWQdp/EjDjuCOd0/fbGBiYlXg+P1Mzx2eGj4vBWcwjn5H7o1Q/79vy3D/WrC
	I8jBwLBUnOxH7gdlB0gKFBHv06s2aHZHok0U+DOuu9Est1pE3v9VYGTu2eRkijrNPxuljGy4U6k36
	FV2eh/7wBDhh3Z0TwUG27MUE+N2oZw1pj/nRJCFkNs52KA4m/fs5+oWSxU2U7bB+YcDly4FQq31nz
	cDsr1XYv/D+4MjFhYSpFcCQrJnw8QyYebDXPfmUZy4jKe0ypIfbxCN/yvwKDIZ/7XKhYH+NibVrg8
	hiOPwy9w==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIk-00000006aye-1tmn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:05 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134291455e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206261; x=1796811061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=EaTYCgg8lgIXnqHaosI7J3cixYUWUwbjNrc2HlTYnJNAZ8gS9T+rd3EGNEySG8WuJ3
         c/ony47GFd+wp4/3ro3TZtGhT5Kfjig5OfjOcKjPqHcJgwoG1T0ZqVgxdf2UQ3/enjpw
         rw+N/D6Oz4MWcE7O/QQxkhZauLq5bj5+ozlakCBgtvQ9GH38CHAhIzTHwPBIW+MWvU3Q
         FBzcoM6Adg1v4q2mXN5ycLhfRoxm2HIrYvqwEWFhi0FV44LYX7n4VQf6r5zYN/qI/oSj
         ooeDSAwwGyl+RpI01uh7qAGh/+9/6smw/GuQthoM1fyHQzrWIDsEnXetvn9Ih5x282BQ
         SBYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206261; x=1796811061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=J7VxeE5hEXi+bl+bbG16lTg+wbBarV9BHu7U5VfBglBfl1HrXEI3G0wbeqaIv4Armn
         52hi6yVvBYv7EEHwTYFK/Y4l9JysxxYVhUrnVhCCbuErHiICV1/fbBoul/WSOKHhXYDG
         +eT3aLp5JI82WGd1h8zELipjn8yLbeja/GWLgHzqFp60cMF36uEU2hTqrBl/J64hAG3m
         79xGPAg7b8azLG3qJNoQt2hgnqwPWsEFv8qn3vfwE8Zf9Md7AYqJRy8D7YDDrSs1shTE
         6SP9M/pxpKQ5S6eFgFfMUTkU3TXronr40k/Vqu/uRhfayRXhgdHy04+ns5B2LOmrvJOt
         zRWg==
X-Forwarded-Encrypted: i=1; AL+hErFsUtoFDEyPG/4c93iIIKK30IOToDu2szb7u6kJ0MX6/+kSYlhWv3fUXssnsQYRBfztVNYPa+DJ1uuQFJvD/pPJ@lists.infradead.org
X-Gm-Message-State: APuU4Z9XzK+t9euoA5RflwLx5w6ZCskHBqI/VeeaaJtlJayhTHqWA2d4
	eGnjxmbgj5JrhLHyruE84YL6d0rykJ5cex+0+BzwYRT2gcjGZRZNleHN
X-Gm-Gg: AZFdTZd88K7lIRII/GRAp/YpsgI49DfMdsnBqf7+kRWzf8kZWm6b32pQaGrrfuF7HEr
	ICYXgVOhGcjYkm0j//CkAR1dLb5EbG3UDd7osdiBWbyM31GnLEcKzcUIRb+ZyMrRQqIb5IS93rz
	ItjgNwbTr9W2Tn7hsmBog5I18jM4Wa4e+C8+wSxWfIPoWKEmP0eQVORMDSB/l5WNYFlK9zGxByi
	+mFAlJdGEf067Hxmlx3qKhOdYFfA8DDhAHBxTHjRmBcBENI/Icwkd8jCq7I8NK0UQX1E3+4Kk0V
	KGiPScIFLD/LSslNU5QvbyY6l8bJ8YhFfCvS4nDPTxTIdtAN9z8hoCzcf7olvw4MW1Dtg89noZj
	ld30/UzL+0VPcuwFSnfR6PomYuiVGbY6SMms0EVTreY3bW+zgGgtP05EYMejvQ5oVw7/rAXgDab
	yDk3vCqIpMRXmeamY1zaN1Hx+Y43PxfhxmXtvuub8mpcHrkPGwbFB8x/zz60diVCOLOLOZSfS62
	qOBq8qP/kvwBVYj+NomXxWgSyDz3efRK0jXtbFXxmKoln/EHhoAVGWKq4GuN3sre2mJ2Udaa2wg
	lLJyu1fpfBvSoeAq5V3YN/YuzkRubwOnlVh3Qf/ffaRkcw==
X-Received: by 2002:a05:600d:82d3:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bb8880f0ebmr826062765e9.9.1796206260656;
        Wed, 02 Dec 2026 02:11:00 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:59 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 30/35] crypto: amlogic: fix hasher request completion and DMA context
Date: Wed,  2 Dec 2026 11:10:31 +0100
Message-ID: <20261202101036.116145-10-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101102_787997_AA4844E1 
X-CRM114-Status: GOOD (  18.02  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Address the review findings on the hardware hasher:

  - Return 0 from meson_hasher_do_one_request() after finalizing the
    request; the crypto engine also completes the request when a negative
    value is returned, leading to a double completion (use-after-free).
  - Fetch the request context with ahash_request_ctx_dma(); the tfm
    request size is reserved with crypto_ahash_set_reqsize_dma() and the
    state/partial buffers are used for DMA.
  - Always unmap the partial buffer in meson_kick_hardware(), including on
    timeout/error.
  - Guard the request scatterlist mapping against a NULL req->src.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-hasher.c | 37 +++++++++++----------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index 710dd413bd51..c8216de20784 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -19,7 +19,7 @@ static int meson_sha_init(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
 
@@ -33,7 +33,7 @@ static int meson_sha_update(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	return crypto_transfer_hash_request_to_engine(engine, req);
@@ -43,7 +43,7 @@ static int meson_sha_final(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	rctx->final_req = true;
@@ -55,7 +55,7 @@ static int meson_sha_digest(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine;
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
@@ -77,7 +77,7 @@ static int meson_hasher_req_map(struct ahash_request *req)
 	struct meson_dev *mc = tctx->mc;
 	int ret;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return 0;
 
 	ret = dma_map_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -95,7 +95,7 @@ static void meson_hasher_req_unmap(struct ahash_request *req)
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return;
 
 	dma_unmap_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -117,7 +117,7 @@ struct hasher_ctx {
 static bool meson_final(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	return !ctx->nbytes && rctx->final_req;
 }
@@ -127,7 +127,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	unsigned int blocksize = crypto_ahash_blocksize(tfm);
 	unsigned int copy;
@@ -163,7 +163,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 static unsigned int meson_setup_data_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
@@ -202,7 +202,7 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_flow *flow = &mc->chanlist[rctx->flow];
@@ -215,10 +215,11 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 					  msecs_to_jiffies(500));
 	if (ret == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", rctx->flow);
-		return -EINVAL;
+		ret = -EINVAL;
 	} else if (ret < 0) {
 		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", ret);
-		return ret;
+	} else {
+		ret = 0;
 	}
 
 	if (rctx->partial_mapped) {
@@ -231,14 +232,14 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 
 	ctx->tloffset = 0;
 
-	return 0;
+	return ret;
 }
 
 static void meson_setup_state_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_desc *desc;
@@ -266,7 +267,7 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	struct ahash_request *req = ahash_request_cast(areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	struct hasher_ctx ctx = {
 		.tloffset = 0,
@@ -358,12 +359,12 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	crypto_finalize_hash_request(engine, req, ret);
 	local_bh_enable();
 
-	return ret;
+	return 0;
 }
 
 static int meson_hasher_export(struct ahash_request *req, void *out)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(out, rctx, sizeof(*rctx));
 	return 0;
@@ -371,7 +372,7 @@ static int meson_hasher_export(struct ahash_request *req, void *out)
 
 static int meson_hasher_import(struct ahash_request *req, const void *in)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(rctx, in, sizeof(*rctx));
 	return 0;
-- 
2.47.3


