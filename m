Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D8E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxYn4FAq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXAFELB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=; b=oxYn4FAqHywoR6WsbBN82rFRSs
	9XwGyeQ9urH/5hFvqDuXfI9AOc4ozU0LeX8LJ7kJIyaBGHKA1XDC9bH6H9COHtppizoC82CVa6GGP
	5AEVisJXzclOKJ6JTRg9s78lHytZR1NaNpQoa/RiFf3Cyjld0gQUbXIUurWqat0oWl+o1p/5fPsLq
	24yXz4p3NAIwXdMLL2Nr/USNmyJxqRy+o6MqSZ8bHoUzFEYOjhbduNZ/PhECqJQo0xh8hMOJs4jFJ
	JKSXt2j35yjJyUp4nutEU3lScmn+NzzXmkL/gu+fbBXfCDFwA4HVOZqpLx+EnFdxM1UL9g0D+hcM5
	5aRsbK+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj965-00000006vd9-0srP;
	Thu, 31 Dec 2026 05:53:09 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj961-00000006vc6-2AEq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:53:07 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b7839816d1so11354413c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696384; x=1799301184; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=;
        b=ZXAFELB3UyTYsFq9Rym7Q3jaiIhnrG+93YxjsTJvC6k/yfl8eFGaSwmB3yxqmnagW/
         QoytC/WITMEqIak18+hDdvjmePr6zZnhgCSNWmaMWQX60FVLhz0FJA3Hfx6ddmL6I5Dt
         2fwacuUk0yeGdLUw59XL0KgvFvvSBwHAIlMAue5h9dcbcLMUF3SoD9UU77UffubbBMA9
         U4iJVFvdKNy+ImkdD9TAXJyNi/gIVs5t9KDt6Z8iwGu3ySiR4DjFMaizA5gtUuykevcq
         rpgqpCWRFC57sXXE48DHannUXyjNFzd3pwz6lcY/pSHUq72qp/YsF/tXoY6W9gQIfuWP
         i65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696384; x=1799301184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=;
        b=L6+Q/rkKZMzNyESPra+s70NRm23GGc1ryNvgbVPZajkOlegH5C8RLlaWXOSAwJZDDj
         h69akq//VD3jvVTXjcOqIvUyOyxAsHP6mlX4K+SBzVJBdOgw97fYlCsOEWJkUiKNtr7l
         9ELXnc8YmYY78HTyIKJ95+uEwZk6vdYH4XZzQVsPSkFOIJIxbwFriYFVgRmvoEUqLbKZ
         MvkRBF+1ez7RvcR/88E7W2BdGvcUNqS5P6SgqiF0kFKZ35ZyVngpD0nUrL5TszWbFHNe
         W7sIATMLhAt+joJ0lZVULuQwgIdFZRxrg9lfw1XJfDV2r6SVz+uHDVLDWKcgVCpn4w1g
         llMg==
X-Forwarded-Encrypted: i=1; AL+hErGW9zXPjO8NJYnbBRrARIdEcS262ynfWquh0M4wL/O6gLnqNzkNHPJF9QiFG1h0SGnic6luviZ4yf9A8WyBRae0@lists.infradead.org
X-Gm-Message-State: AB4q+uFx5VOzo8SJGCAQT/O5l6TcU/InNw0DLgptuGtQ3VpP8GgrFixi
	laQFZsRWZvfGY8gLFawBbUmfMo/tyOmPnkKBixmDBf2YKZ5BcYRBumCo
X-Gm-Gg: AZFdTZfRspqovfh9Ge7t1QpHGV09QGgjzRyXndz6C6H9V/w+WyZEJOoQMXqLK+pwgtV
	n+YlXlMhNUo07Bu/KUZARcqg6nFWq1ZsHyijeU/OIRQyTs6BL8n/8H45pS4IOP891a4Nuw3xgej
	CSbdeAiWjpaGdtriXJeH/AecpCmeKiJGKFsOV2WLPzMBsnW+py8+oo8PrkFJsRiOAOly9185yqV
	WDR1tke6yXDv4aSKVuGu95ZSPsvkP9+4JWtvG91tBaBG4X0F6Nb2o4iIir/A5jk2n55zUeJzrWG
	R9hzTHj6DpFPDX1OLUvT4zTrenha+FOs3wmJ2p+B8uXQtM7mo6mc+FvLqXRzHeGOe4UsBLhP/vU
	HcomKydUtV5bnD5PLgYE8szZUnT9DrL03IRHEQAcpOSh7NQWu6iKlWinLprDkhR7kSB42uXKjp/
	d2p8UQsXb1Lp/enKyj1bitKS6tPg6B48eCXG28cRRznm4Ju+s4mAzkyWbFdZdGNb7wJdmdjx29T
	mZvXy7m9Atb79GepMpF1XY0Lg3jBFpxH3wU4n13M0RcNR2S0YShxEhlmF1WXBKrdMPLeoMRsjQD
	KFBxJl7JhR4CQ5lnDOmHsjAMPvb9GxKCsTc=
X-Received: by 2002:a05:701a:8152:10b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1c9b373473emr31603278c88.3.1798696384302;
        Wed, 30 Dec 2026 21:53:04 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm115774891c88.8.2026.12.30.21.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:03 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Thu, 31 Dec 2026 13:52:56 +0800
Message-ID: <20261231055256.2177400-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215305_566370_911478C3 
X-CRM114-Status: GOOD (  14.46  )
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

aspeed_hace_probe() registers aspeed_hace_irq() via devm_request_irq()
before enabling the clock, initializing the hash and crypto tasklets,
and allocating the four DMA buffers. In aspeed_hace_remove(),
crypto_engine_exit(), tasklet_kill(), and clk_disable_unprepare() run
without freeing hace_dev->irq.

As a result, aspeed_hace_irq() remains active across tasklet_kill(),
clock disable, and devres DMA teardown. An interrupt arriving during
removal or probe error can touch unclocked registers and re-schedule
either done_task after tasklet_kill(), causing a use-after-free once
devres frees the DMA buffers and hace_dev.

Switch to request_irq() and free_irq(), moving request_irq() to right
before aspeed_hace_register() and killing both tasklets on late DMA
allocation or IRQ request failure. In aspeed_hace_remove(), keep
crypto_engine_exit() for both engines first so in-flight and queued
requests drain while the IRQ and tasklets are still active, then call
free_irq() before tasklet_kill() and clk_disable_unprepare().

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 108713a713c7 ("crypto: aspeed - Add HACE hash driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Keep crypto_engine_exit() for both crypt_engine_hash and
  crypt_engine_crypto before freeing the IRQ and calling tasklet_kill()
  so in-flight requests can complete instead of stalling
  crypto_engine_stop() for 10s per engine and leaking kworker threads
  and streaming DMA mappings.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since aspeed_hace_remove() always frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230153507.1757728-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_HACE_HASH=y,
  CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y, make W=1, 0 warnings).
  Reproduced pre-fix KASAN slab-use-after-free in
  aspeed_hace_hash_done_task and verified 10/10 clean iterations with
  v2 in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/crypto/aspeed/aspeed-hace.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/aspeed-hace.c
index 4c44304..c729aa2 100644
--- a/drivers/crypto/aspeed/aspeed-hace.c
+++ b/drivers/crypto/aspeed/aspeed-hace.c
@@ -128,11 +128,6 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (hace_dev->irq < 0)
 		return hace_dev->irq;
 
-	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
-			      dev_name(&pdev->dev), hace_dev);
-	if (rc)
-		return rc;
-
 	/* Get clk and enable it */
 	hace_dev->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(hace_dev->clk)) {
@@ -185,7 +180,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!hash_engine->ahash_src_addr) {
 		dev_err(&pdev->dev, "Failed to allocate dma buffer\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine context used */
@@ -197,7 +192,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_ctx) {
 		dev_err(&pdev->dev, "Failed to allocate cipher ctx dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine input used */
@@ -209,7 +204,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_addr) {
 		dev_err(&pdev->dev, "Failed to allocate cipher addr dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine output used */
@@ -222,16 +217,24 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 		if (!crypto_engine->dst_sg_addr) {
 			dev_err(&pdev->dev, "Failed to allocate dst_sg dma\n");
 			rc = -ENOMEM;
-			goto err_engine_crypto_start;
+			goto err_tasklet_kill;
 		}
 	}
 
+	rc = request_irq(hace_dev->irq, aspeed_hace_irq, 0,
+			 dev_name(&pdev->dev), hace_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_hace_register(hace_dev);
 
 	dev_info(&pdev->dev, "Aspeed Crypto Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&crypto_engine->done_task);
+	tasklet_kill(&hash_engine->done_task);
 err_engine_crypto_start:
 	crypto_engine_exit(hace_dev->crypt_engine_crypto);
 err_engine_hash_start:
@@ -253,6 +256,8 @@ static void aspeed_hace_remove(struct platform_device *pdev)
 	crypto_engine_exit(hace_dev->crypt_engine_hash);
 	crypto_engine_exit(hace_dev->crypt_engine_crypto);
 
+	free_irq(hace_dev->irq, hace_dev);
+
 	tasklet_kill(&hash_engine->done_task);
 	tasklet_kill(&crypto_engine->done_task);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


