Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DB1606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OBAADvXC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9/6mwIH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=; b=OBAADvXCtSyQA0pfpAeNPJfu1V
	yCXIFgUuWHbPMTqfJoo6G1sMKHo3j1bxIvLai9G57GJ1f25+v0+PF455CI67cAQ3IFIV+5K72C0SP
	y358TsI0X/4VuvkBkOaaFInVSt4DdqigXnLeXMOpLMqSLGFR1XuC6JPRDKcZzPwREAefpI9E+Msfj
	+vLSjqm8weEVhyCyy1CIgKbcHzLVYxKlS2/Ah9twZC13pw7/SEqdAqbZJVAXXT01oVl0WWLXwcOts
	aCpj8WdJHarfakOvZhIUZnhwv9Nrly0pcPVcuurgqiyA65rbr70UpIhhDjSJvC3+XyLNzJdw4Rq56
	TfnMgqWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiviA-00000005ys2-0yIp;
	Wed, 30 Dec 2026 15:35:34 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivi0-00000005ymv-3sFA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:35:26 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3130448b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 07:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644924; x=1799249724; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=;
        b=b9/6mwIHF9Ki3GsTaPPm+O1K/VeUt5mX3kj0MO5w57JcPtGgXCYXziuPzZwBF+F4+X
         29XFuxQBIOccfQIKIZRWC+zwPfS0TdefaSaLrgJ4xYSPncffGN792dw7ekevP3UWIKBG
         A6/iSR5GmGiKIrmQs30bXsDmKrVl8uhZlrfYO8KxUp4oN6OZsNvArsqmWnPIvMpdP01S
         2UxPqMGZohbW6hYNlKFSjQ6IENMXSQZZ2Kn72F5ov2KrbETjXM65k7bKqdi+aQacUukH
         z9OtlijJa34QFIE8yRuQBvjFAHNYQ1QTRP42B1go3zPfJTf6AA4OsXuUJ4ucwg0C3y4p
         E++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644924; x=1799249724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=;
        b=PApsphSSRxEXfF7Qb5+ooqmmw+6XFwpvYirZ5fqXDzCGLrd1hTysU4+zayZqQFQWF8
         cxSR4IeCHHIhmwQ7Q4yrLrqUtjpjXdb2R6wOl4rAMmsUboU8fsF9jFJr9o5UAb6zFbBY
         BcPZDn0qgIM0tI2+iboKjt2z8EjoWiIADd+IoixS3zbgsRJptnDug2ciUATp1cL8RPIw
         +/FrGFOrMUiMJ6s/eXwl7MWMhfcKG+OcNsse5Ial0ObMViGqRem5FmVxsjEzsjcmAGgA
         3gLb9VWx2gQZl8C5JqelPPAL/OuGzG+OGYkkKVYa0giMNSBK0PspkMmNHxu4Euj0yvGv
         og1A==
X-Forwarded-Encrypted: i=1; AL+hErEMaCqRFDZVj8ZLldFeeafgEWEEgMb1ketBKQMKVDRJ7l0z8+lhlI2wNVow97EN7cJs9xev+GgqtO8FZodKrM67@lists.infradead.org
X-Gm-Message-State: AB4q+uHYRPgPlzWAhgjpe6Qii3ELMZrkHq5n0WHYZukdOF8AwZ5ytcdj
	G18ASDUoUpAv1yfcwawNCqzCp/ZjBCXDb9prYMbDyTma1JxbVJKG4qFz
X-Gm-Gg: AZFdTZfwp0NMIczNdb0Ce9xDWqz/mL3Beo0iz3VPg5MYL4Uy1kSCsfbw4DV7ClmY6EN
	ZThXX7M5R+tYT1BLBlQYSXWOCZ+gF1Bz9EmwNJ8IFYlkrQ/T/J7BZZnyT8l6aOsJec14hgemPJm
	TUIELINaHNprdF4WWsAxiPdXbB7lsfa1Kuvl/zX/jPRq1Q4JgYoFX+OzkXO3hCpHhCqbkE4p5Xq
	y+S0QZgKau3uKtzF9V1fNT8hjmRO+n+jISnR21EwH626EsXzpBUJ0koMxEQFob9OV/8N3b1Ey4I
	ttT/0a2+4Cggwld62rtrNSEnsIXbH+Xg82lxk7SkzUfcXu9Nlwl1PVUr4mn1ZQrkeYwQjy5zTvc
	C9/ImhgK0+UPNVpn1pagWT8jwc4VA7l8JMEPim5x3Q/6FfO2OpRDJsxiTwEKqYs/rxfOHhMfidZ
	03oEp825q/A87VZiGIwSYX7LBAN8IOPkjp5Iddm+9W6oECMXd/DxUE8Z7qUMXHH0pGeB72AtEFW
	t42b7OhvccMSeH8cJxmeC3pyErwKgff4lVsX0CQxTWKiHMh2ndjOmvtTNzJAR9FMoLAztzNsmoa
	ENE4HxYqhDrLAoE5a/YwpzLcSU2NDZYGzEld
X-Received: by 2002:a05:6a00:94d6:b0:8f2:3d86:69d2 with SMTP id d2e1a72fcca58-8f274deb944mr21997715b3a.29.1798644923696;
        Wed, 30 Dec 2026 07:35:23 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm24650470b3a.54.2026.12.30.07.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:23 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on remove and probe error
Date: Wed, 30 Dec 2026 23:35:17 +0800
Message-ID: <20261230153518.1757883-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_073524_981398_7572DDE2 
X-CRM114-Status: GOOD (  13.14  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atmel-aes, atmel-sha, and atmel-tdes all register an IRQF_SHARED
interrupt via devm_request_irq() before acquiring their clocks,
buffers, and DMA channels, and none of them frees the IRQ before
tasklet_kill(), DMA cleanup, and buffer cleanup on remove or probe
failure.

Because the interrupt line is shared, atmel_{aes,sha,tdes}_irq() can
fire after tasklet_kill() and after DMA channels, bounce buffers, or
clocks have been torn down, re-scheduling done_task and leading to a
use-after-free once devres releases the device structure.

Move devm_request_irq() after DMA/buffer initialization in all three
drivers, and call devm_free_irq() before DMA cleanup and tasklet_kill()
in both the remove callbacks and algorithm registration error paths.

Fixes: b0e8b3417a62 ("crypto: atmel - use devm_xxx() managed function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ATMEL_AES=y, CONFIG_CRYPTO_DEV_ATMEL_SHA=y,
  CONFIG_CRYPTO_DEV_ATMEL_TDES=y, make W=1, 0 warnings). Reproduced
  pre-fix KASAN slab-use-after-free in atmel_sha_done_task and verified
  10/10 clean iterations post-fix in QEMU with a DT-overlay harness;
  not tested on physical hardware.

 drivers/crypto/atmel-aes.c  | 13 ++++++++-----
 drivers/crypto/atmel-sha.c  | 13 ++++++++-----
 drivers/crypto/atmel-tdes.c | 13 ++++++++-----
 3 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
index a321dcf..9ade9f4 100644
--- a/drivers/crypto/atmel-aes.c
+++ b/drivers/crypto/atmel-aes.c
@@ -2363,11 +2363,6 @@ static int atmel_aes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, aes_dd->irq, atmel_aes_irq,
-			       IRQF_SHARED, "atmel-aes", aes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	aes_dd->iclk = devm_clk_get_prepared(&pdev->dev, "aes_clk");
 	if (IS_ERR(aes_dd->iclk)) {
@@ -2397,6 +2392,11 @@ static int atmel_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_buff_cleanup;
 
+	err = devm_request_irq(&pdev->dev, aes_dd->irq, atmel_aes_irq,
+			       IRQF_SHARED, "atmel-aes", aes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_aes.lock);
 	list_add_tail(&aes_dd->list, &atmel_aes.dev_list);
 	spin_unlock(&atmel_aes.lock);
@@ -2415,6 +2415,8 @@ err_algs:
 	spin_lock(&atmel_aes.lock);
 	list_del(&aes_dd->list);
 	spin_unlock(&atmel_aes.lock);
+	devm_free_irq(&pdev->dev, aes_dd->irq, aes_dd);
+err_irq:
 	atmel_aes_dma_cleanup(aes_dd);
 err_buff_cleanup:
 	atmel_aes_buff_cleanup(aes_dd);
@@ -2437,6 +2439,7 @@ static void atmel_aes_remove(struct platform_device *pdev)
 
 	atmel_aes_unregister_algs(aes_dd);
 
+	devm_free_irq(&pdev->dev, aes_dd->irq, aes_dd);
 	tasklet_kill(&aes_dd->done_task);
 	tasklet_kill(&aes_dd->queue_task);
 
diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d7f5c1b..ce039c5 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -2617,11 +2617,6 @@ static int atmel_sha_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, sha_dd->irq, atmel_sha_irq,
-			       IRQF_SHARED, "atmel-sha", sha_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	sha_dd->iclk = devm_clk_get_prepared(&pdev->dev, "sha_clk");
 	if (IS_ERR(sha_dd->iclk)) {
@@ -2645,6 +2640,11 @@ static int atmel_sha_probe(struct platform_device *pdev)
 				dma_chan_name(sha_dd->dma_lch_in.chan));
 	}
 
+	err = devm_request_irq(&pdev->dev, sha_dd->irq, atmel_sha_irq,
+			       IRQF_SHARED, "atmel-sha", sha_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_sha.lock);
 	list_add_tail(&sha_dd->list, &atmel_sha.dev_list);
 	spin_unlock(&atmel_sha.lock);
@@ -2663,6 +2663,8 @@ err_algs:
 	spin_lock(&atmel_sha.lock);
 	list_del(&sha_dd->list);
 	spin_unlock(&atmel_sha.lock);
+	devm_free_irq(&pdev->dev, sha_dd->irq, sha_dd);
+err_irq:
 	if (sha_dd->caps.has_dma)
 		atmel_sha_dma_cleanup(sha_dd);
 err_tasklet_kill:
@@ -2682,6 +2684,7 @@ static void atmel_sha_remove(struct platform_device *pdev)
 
 	atmel_sha_unregister_algs(sha_dd);
 
+	devm_free_irq(&pdev->dev, sha_dd->irq, sha_dd);
 	tasklet_kill(&sha_dd->queue_task);
 	tasklet_kill(&sha_dd->done_task);
 
diff --git a/drivers/crypto/atmel-tdes.c b/drivers/crypto/atmel-tdes.c
index 562bff7..be35a19 100644
--- a/drivers/crypto/atmel-tdes.c
+++ b/drivers/crypto/atmel-tdes.c
@@ -939,11 +939,6 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, tdes_dd->irq, atmel_tdes_irq,
-			       IRQF_SHARED, "atmel-tdes", tdes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	tdes_dd->iclk = devm_clk_get(&pdev->dev, "tdes_clk");
 	if (IS_ERR(tdes_dd->iclk)) {
@@ -972,6 +967,11 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 				dma_chan_name(tdes_dd->dma_lch_out.chan));
 	}
 
+	err = devm_request_irq(&pdev->dev, tdes_dd->irq, atmel_tdes_irq,
+			       IRQF_SHARED, "atmel-tdes", tdes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_tdes.lock);
 	list_add_tail(&tdes_dd->list, &atmel_tdes.dev_list);
 	spin_unlock(&atmel_tdes.lock);
@@ -988,6 +988,8 @@ err_algs:
 	spin_lock(&atmel_tdes.lock);
 	list_del(&tdes_dd->list);
 	spin_unlock(&atmel_tdes.lock);
+	devm_free_irq(&pdev->dev, tdes_dd->irq, tdes_dd);
+err_irq:
 	if (tdes_dd->caps.has_dma)
 		atmel_tdes_dma_cleanup(tdes_dd);
 err_buff_cleanup:
@@ -1009,6 +1011,7 @@ static void atmel_tdes_remove(struct platform_device *pdev)
 
 	crypto_unregister_skciphers(tdes_algs, ARRAY_SIZE(tdes_algs));
 
+	devm_free_irq(&pdev->dev, tdes_dd->irq, tdes_dd);
 	tasklet_kill(&tdes_dd->done_task);
 	tasklet_kill(&tdes_dd->queue_task);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


