Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C48606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwapTe/C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhWKYLKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=; b=cwapTe/CDr3D8F
	zFHwX2pzjd1ENXc7f9h2tP0r+CbhPCDnI3tORKKdjalV/e4izH3pnUROZPmTaucoArT6ikQ6f0zrh
	wwsJ12FD03Iac+oNgMd+NwNKJYAFBDxFa3Pzu9K2X4DqbPNW0Lti0Gzp/TRI21wxXVa+xK6ZzHu8l
	GWX1L3XtkuDl+2meVd6Mea7y1cGv6XulmGXhZX7yj+9qACcuqPRIVyCL4pqqApe5cBK0jk3t3ARW6
	/hPsdWQWV5L5f/rw5PixW8Y/62QOGGo0QZhUtrWkcLFxEfbo1Yj75udwjYRXGo4DSubf8bDlpVcYr
	jYvn+Buq/BH61c9J1GXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKPu-00000007F9i-3cSA;
	Tue, 01 Dec 2026 09:44:55 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKPs-00000007F8J-0saY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:44:53 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7391299a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118291; x=1796723091; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=IhWKYLKG8B0r5SSxZzFuICh230Qh7JWOT81rKmyE75cuXPrramkLN4Q5GEOTJ2c+KM
         bWqSljuqAWOu3Rmn5AoxcyO1Y43xwk/2IQ3Akjls33avyQkixTQDfzhQByswA3iCt5eX
         LSRwKyZU/6zKpHn+jPOhBT+H5YCX/u3AwiKr70i4j7i2uF8FSUtWbA8crX7L3zu4OcN2
         0CfGTHKtd3hVgXRIFtdCkhneqjqrUcj7mtZ/Mj7rL0B6mXSjNKvLbw3TSXdlUoq6jFvo
         FAdEf3KiVZFdOUmTuOti2OCvhBHLt2QOXEgvL367c5LMCGgtchmEh/mt3CS1J1MnE7Xx
         O0eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118291; x=1796723091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=Xlf2J/1Bo+lRWrNmIyWwj7y0Q0sBhQLGpm4HOeNKxaNuh0ftllJwuHzdZVK2yT7dJd
         bAxdMF0zKybTEOtuKNq/Epk+UzczHJ0nuGpb/S+bRX1nyR4p3TtzeUcLHuO7r27Tb/Uo
         Q5oq8m6VNdrOo+H7QDdPWc1OqxnXknimk/sBCg4WzhMQ0cjG64JzcCruEat6sHZQkyxS
         opiFZqDlaP4UZhe0EyVsRTe5pS8mD/FlazjyIkuQaHpiI/7Sp5sa1pTb8LM6InIpULhV
         cLKSCTLhvQ1nfj8yyZRTGCJNyn//ac5ZsOZBRr3ZTY8M6iVsbe8i5wLBOM5237tidPvT
         NeNg==
X-Forwarded-Encrypted: i=1; AL+hErHQuXNKmKF0OJufmA1vfvuGQncta9QM6NFuc13MbvjP3C4zrlj8cQFxVOTIrxmQagqtYlQ9l4mUoamIEiHTn+GQ@lists.infradead.org
X-Gm-Message-State: APuU4Z+HRE1kf0DEdCe7504MRGhaIo61aJ85BKY87gKA90ROjeR6aCIW
	tY0IgKBE/d255ZSI8ThpJ9nYS2brteuxz7Xl3YqAjH9cppVtAZgfiSpO
X-Gm-Gg: AZFdTZdjZRmKoQBxC6vRUqyHrUAsiHtPGKtxg9z2gBeAatyPtS0tpoKPwqaYcKuhTYz
	YwVqGvUiRKI6mFky32n70h/jYWm4egfQDK7QBbQFp7BOJGU5D3Kh0wVJ+QGjJKg5jkMsLfLwlMc
	BEvkZLVwzj5MFgay3TRaaE70IJDxYbWn723NXcH+TvsdE7c2rDGTqhNveKcZbqguJUVRy+v6kqa
	1a/sCpbgCfG3EB2JabZ5e2TF2+9JNeWPIW00GXplc5iuJx3+ywI5fpOyLJf4kj1ZqQl1cey8VNc
	c6WkdeSSdotcKsQpVCX2JNHIXfKRP4+ZZTDPsXnFil8iBsxPUULItPqVL6GJUgxSWvBgZRRAQRh
	xdQZ5xRzDmjObmWH8nVusYKYIC2kUQ8E5jzjnRuSZeRs+vp0hyBhoD/Nzd8Mtv4pB2Ot+ldLThT
	ZfwaCvm2HIoWkp0XAatHuqEVw++sH6Se49Y4VhmtYRGrvzgy6VAEKwhzn56K5YSDS3iBC84bQtO
	9N3+X083nWvY6nrRniBYKel50Ew54AuALLiFroZvd0gIBnn6PFQVcGF5B4NTi9IGuP7vBX45W1v
	kjG3Oy/+JCpBY/Hsq57ZCJdvhMEWFfsUvyCAyJj2cK/sKgC6QphjPihdCZW2VdqCp+kWx5qbcdX
	9w5UReRNoHBh7VaKmgfgMF1muRx0twx0ah8EAVb+mMlEk
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr71525a91.49.1796118291338;
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
Date: Tue,  1 Dec 2026 16:43:42 +0700
Message-ID: <20261201094343.26675-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014452_253415_6F58E8C2 
X-CRM114-Status: GOOD (  15.83  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
PCM and component registration.

This allows removing the remove callback and simplifies error
handling in the probe function.

Reviewed-by: Olivier Moysan <olivier.moysan@foss.st.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 67 +++++++++--------------------------
 1 file changed, 16 insertions(+), 51 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f6f7d4aaa94d..467c3c583a00 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -396,24 +396,16 @@ static int stm32_spdifrx_dma_ctrl_register(struct device *dev,
 {
 	int ret;
 
-	spdifrx->ctrl_chan = dma_request_chan(dev, "rx-ctrl");
+	spdifrx->ctrl_chan = devm_dma_request_chan(dev, "rx-ctrl");
 	if (IS_ERR(spdifrx->ctrl_chan))
 		return dev_err_probe(dev, PTR_ERR(spdifrx->ctrl_chan),
 				     "dma_request_chan error\n");
 
-	spdifrx->dmab = devm_kzalloc_obj(dev, struct snd_dma_buffer);
+	spdifrx->dmab = snd_devm_alloc_pages(dev, SNDRV_DMA_TYPE_DEV_IRAM,
+					     SPDIFRX_CSR_BUF_LENGTH);
 	if (!spdifrx->dmab)
 		return -ENOMEM;
 
-	spdifrx->dmab->dev.type = SNDRV_DMA_TYPE_DEV_IRAM;
-	spdifrx->dmab->dev.dev = dev;
-	ret = snd_dma_alloc_pages(spdifrx->dmab->dev.type, dev,
-				  SPDIFRX_CSR_BUF_LENGTH, spdifrx->dmab);
-	if (ret < 0) {
-		dev_err(dev, "snd_dma_alloc_pages returned error %d\n", ret);
-		return ret;
-	}
-
 	spdifrx->slave_config.direction = DMA_DEV_TO_MEM;
 	spdifrx->slave_config.src_addr = (dma_addr_t)(spdifrx->phys_addr +
 					 STM32_SPDIFRX_CSR);
@@ -919,26 +911,10 @@ static int stm32_spdifrx_parse_of(struct platform_device *pdev,
 	return 0;
 }
 
-static void stm32_spdifrx_remove(struct platform_device *pdev)
-{
-	struct stm32_spdifrx_data *spdifrx = platform_get_drvdata(pdev);
-
-	if (!IS_ERR(spdifrx->ctrl_chan))
-		dma_release_channel(spdifrx->ctrl_chan);
-
-	if (spdifrx->dmab)
-		snd_dma_free_pages(spdifrx->dmab);
-
-	snd_dmaengine_pcm_unregister(&pdev->dev);
-	snd_soc_unregister_component(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_spdifrx_probe(struct platform_device *pdev)
 {
 	struct stm32_spdifrx_data *spdifrx;
 	struct reset_control *rst;
-	const struct snd_dmaengine_pcm_config *pcm_config = NULL;
 	u32 ver, idr;
 	int ret;
 
@@ -978,46 +954,36 @@ static int stm32_spdifrx_probe(struct platform_device *pdev)
 	udelay(2);
 	reset_control_deassert(rst);
 
-	pcm_config = &stm32_spdifrx_pcm_config;
-	ret = snd_dmaengine_pcm_register(&pdev->dev, pcm_config, 0);
-	if (ret)
-		return ret;
-
-	ret = snd_soc_register_component(&pdev->dev,
-					 &stm32_spdifrx_component,
-					 stm32_spdifrx_dai,
-					 ARRAY_SIZE(stm32_spdifrx_dai));
-	if (ret) {
-		snd_dmaengine_pcm_unregister(&pdev->dev);
-		return ret;
-	}
-
 	ret = stm32_spdifrx_dma_ctrl_register(&pdev->dev, spdifrx);
 	if (ret)
-		goto error;
+		return ret;
 
 	ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_IDR, &idr);
 	if (ret)
-		goto error;
+		return ret;
 
 	if (idr == SPDIFRX_IPIDR_NUMBER) {
 		ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_VERR, &ver);
 		if (ret)
-			goto error;
+			return ret;
 
 		dev_dbg(&pdev->dev, "SPDIFRX version: %lu.%lu registered\n",
 			FIELD_GET(SPDIFRX_VERR_MAJ_MASK, ver),
 			FIELD_GET(SPDIFRX_VERR_MIN_MASK, ver));
 	}
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 
-	return ret;
+	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, &stm32_spdifrx_pcm_config, 0);
+	if (ret)
+		return ret;
 
-error:
-	stm32_spdifrx_remove(pdev);
-
-	return ret;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &stm32_spdifrx_component,
+					       stm32_spdifrx_dai,
+					       ARRAY_SIZE(stm32_spdifrx_dai));
 }
 
 MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
@@ -1052,7 +1018,6 @@ static struct platform_driver stm32_spdifrx_driver = {
 		.pm = pm_ptr(&stm32_spdifrx_pm_ops),
 	},
 	.probe = stm32_spdifrx_probe,
-	.remove = stm32_spdifrx_remove,
 };
 
 module_platform_driver(stm32_spdifrx_driver);
-- 
2.43.0


