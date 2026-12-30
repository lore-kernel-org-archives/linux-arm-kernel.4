Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAC7606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svHaqBZB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4UFj3yr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=; b=svHaqBZBoyPrqIai0rdZiUu99G
	fglZP/DsDafosgRECq2RVzS1GAVPbK9WhwcjYkGbQJdv29accERpZ8ZSGVPHTNnAbAenIbMA8Kk7B
	tJNnNU7IYeQQ/bRtlSWPa4mv+4/kwDwpTKkkzXZkX7CIusIujBIqEv9mK56P3i9CRBQiHv1z5dXOf
	lalg/xEpOw65l/LiGOPnZO0cMHQX17FysvR5EjSQiPQJ+86TCVbQdUYhhJ34vzdfan6ITDmAeeQV+
	a8ArYTstP7bshLjjVorb/Sou32w3uW7UGwmbV3oevOR66a1zEPQe1IexU6g7VyzkuhGM+LBsAdz7K
	BPjHdxCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivht-00000005yi3-499l;
	Wed, 30 Dec 2026 15:35:17 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivhr-00000005yh1-2QaS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:35:16 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f775b08c86so40147885ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 07:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644915; x=1799249715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=p4UFj3yr2eauXMwlwIan91ic/CZ68virX2TNojKLN5S9gPz1BSQEyEfMhe775cJvwW
         uL/uyq/umHAfPgSfMC/LQNCS4UaWF9fXcOSFRCHYilYJFvIHpNpVWtZZADi7pwKItYzX
         cRbRPYObMv6/FNoWEkIJZUySTw902B3w0VI1hwoYjhJCsBBxDr6rfcFtB6Oo5dJi3wSe
         M93+lQk2dEwShU76A21YHGhq77x0o1z0QUPLE16L2VRKpiZAjIR+eX2a75uSWeSPQ8zV
         hTld0zE54t72qJTEjZiUI2EC9/5Vdh1kkwwEQqrGDlFSO0IEJMnxMQHzC4mQg+SsH14E
         xKIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644915; x=1799249715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=lBR5SNe+2FAeK9Juk4+nilWTtY7ENMMZ318NQjYxRBjcpkt/WUkW04r6avxKQUb3ke
         BXJ0dG7PlqRDyrr08gOx+Fijl2dX8Hq2R532neJZsBRocFkSRo2UNuSmsveNMa/lNMOt
         bet99qRzTc3VNfUGD7II5sxCiyyr3X2JkMSBZhuE96+iQB58SHZk5eSOLm5WhCxz7sDJ
         taMCZgCVWtJ81xHXeILC9zVg/L/R1jcu5fEvsgHFlSdkyyPXA8HC0IMSV99JewDqKOd1
         FYzbnR8ogTxxALoWP/db1IPHvyWkeo5Ho1klpXOiD+n5bb+n4+zFn66pKtwTNFjD6dCv
         cbMg==
X-Forwarded-Encrypted: i=1; AL+hErGmogFFIg5rZv8pldpeUJqgtHvk0nqVYKmRw5FJQGLBHbdWexbQmGyd/HW4qskW20BC96JR2gUlX+1Vm0ftizPy@lists.infradead.org
X-Gm-Message-State: AB4q+uHGZyCcBC3oDazn5R61qed5h9kewElaNtzeFC8vedj4dOAzniNE
	zFRoAGLFX76Vmr1XKeIUZXDCrAK8AtEBt68OzeybrI7WjwIT3rUhbtKWvnk7VnJCTic=
X-Gm-Gg: AZFdTZcCK7PkgQiRQk9GqAqCr/d1hrDVNDjPetJxEGnkLnLtL28YvMMH1Wi8Ech1hJv
	J8ayAqmbN1VO+8QThUvJWSoQN8IIcF1hjTPDhWR7ZUwAYjJ5fGXNTbxE7WgqHY73EblJRaoZHYj
	Z5Kz9iyUp5tF6eQukYhy2lrDmUDEEawYG7fozx2X+NM1OGM+xyfHC2/9VO0VZcSS5raaIZeDY5T
	Gkjy1an7rih/LIyPwhq9VKknWC+A6+iJEkIUT4vhR4R5jmD3Ys5xEtArDtdivNEpQp491oNfGQ5
	AXEt+s+fncfbh75UsSPeRObGXRUG6AghBLsj3REOI6PdTFcCQwvdwVxs6utq2rN7lXRiIHWTNXp
	mZ/ZKNwnG+TjtAbEzw+4wGUxw1YMCT23NECF8EV4YzWkwPOK1CBdxWkYRgjDRnVHZ3IERG7GCPv
	2DvW7bWMJGwr6yanG5DlTuMLjQCSmZX1LQbOeSKB1noQUq5AOiIlSRD3dMDTqBWRvLpIyKzf7IB
	15DBvhJovd6UwClbRaaTfwMjWTRjYBNTl+SgfGmdzrEAznojRTBtsV003krJGMUdVi6LTnFfi5M
	IhNr2hsE62js/dQaYUQ/T9HoRXBNhlZgHnM=
X-Received: by 2002:a17:902:d2c2:b0:2ef:e285:7086 with SMTP id d9443c01a7336-2f77237bf35mr193526395ad.13.1798644914493;
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm210349235ad.12.2026.12.30.07.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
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
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Wed, 30 Dec 2026 23:35:07 +0800
Message-ID: <20261230153507.1757728-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_073515_629341_FB3F0875 
X-CRM114-Status: GOOD (  12.93  )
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

Move devm_request_irq() to right before aspeed_hace_register(), kill
both tasklets on late DMA allocation or IRQ request failure, and call
devm_free_irq() and tasklet_kill() before crypto_engine_exit() in
aspeed_hace_remove().

Fixes: 108713a713c7 ("crypto: aspeed - Add HACE hash driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_HACE_HASH=y,
  CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y, make W=1, 0 warnings).
  Reproduced pre-fix KASAN slab-use-after-free in
  aspeed_hace_hash_done_task and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/crypto/aspeed/aspeed-hace.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/aspeed-hace.c
index 4c44304..dd5776e 100644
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
 
+	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
+			      dev_name(&pdev->dev), hace_dev);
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
@@ -249,13 +252,14 @@ static void aspeed_hace_remove(struct platform_device *pdev)
 	struct aspeed_engine_hash *hash_engine = &hace_dev->hash_engine;
 
 	aspeed_hace_unregister(hace_dev);
-
-	crypto_engine_exit(hace_dev->crypt_engine_hash);
-	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+	devm_free_irq(&pdev->dev, hace_dev->irq, hace_dev);
 
 	tasklet_kill(&hash_engine->done_task);
 	tasklet_kill(&crypto_engine->done_task);
 
+	crypto_engine_exit(hace_dev->crypt_engine_hash);
+	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+
 	clk_disable_unprepare(hace_dev->clk);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


