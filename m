Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B297606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yomReAi/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PN1N4FZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=; b=yomReAi/205oZ+ZckEkFRqdhLM
	NliuwvsO7yt6HPJFhzyS4RjqilzDNl2+JdBmwkaH901DU1h5Fq7Y5SRaB+u2m7dhHekbFj7LU8HWo
	8myLnAkMlqR3OoznbOxAd6LT3VsmT0yWf9hzU3oN3168Jd5A5NY4VhL1Q8TQmj0jAhNOgLU113EGD
	wvVaoqAsnW5+O74UfkHb92UwMeof+3Yp9GNhItcD4DXwZiY+1JjRi3reIzhQuwCitLbVtnYemfV7q
	hbI0KcHglWkQmhcTCE530wLFhfut4ep5garp03YDhq5Tsi53zZRqeRTsalwWxmeayJYU6VxJ4YQpM
	3LdPQOYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj96E-00000006vfZ-1Nsk;
	Thu, 31 Dec 2026 05:53:18 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj96C-00000006ver-1dZr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:53:17 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38431138772so9280370eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696395; x=1799301195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=;
        b=PN1N4FZk5XyV7tqgA1h5vSNyWCrr3yV13R+/TK/GPVcpXG707QWxp141GP5+Id3+V6
         ENKIbraeLrMjUAysEto5ZV9ccq5k/5xjQlPzKKYcqD0Nd8yXPFV6ywH7kseeCLwvzETB
         eK9cdUMwh4LeqwwEBTfY8lhSKA4d8oo5wjbKi6dkokBwAvXmT0TNd+79Y9s5oK/pKcHp
         kdKbyX6xd7RDk5w6+MBZ8fJk7c4Vw0BN1oSQsqgiS6eQB6WEsEArGHVel2kiDzSV+X7W
         wMGNuw6PSJLk1mVlxPpRzXMj6JufU0/7YWhPN3dnDOTKbGGEFJizgXk3Kg3sJrOYMw20
         f8jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696395; x=1799301195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=;
        b=d3CYHA+lC4KLPBha64UG+WgvHIrqsrjqjKCTlDAfKp7GefyAFZh/1T8LLDsvg+xocd
         yCOCJ7WqVMv0+6AWBDNsiNfnXeRcYc/YhdtYGJDaetozScbSWhm3oxhr55rKETZLK5N3
         4FtjKKxniPkkIMcSjP1QGckLIEPTfOVo9mwhwKC9NHFJ5judACFpSX+74EIy/M7hTxmA
         f92Lslryza69JIzC1A8IBUeUH3CQJGNtJ/mBA5DYn1Vk01AwNFkyf2Y3bMu5Jz87n1/K
         ODzNCqo6FqPwmfD2f56sGC62n5+pSGE5ybsVukulsF970qgbCg/41s//Pwp5BKB55tUj
         49rA==
X-Forwarded-Encrypted: i=1; AL+hErF1hUyHjPH3mkZKKr2kEmMxPqca2ofdkpUlInzcwHhk0TQn8lz6ka+R2puaacmesYdcUyIgUpPJjZXPPbjtx20/@lists.infradead.org
X-Gm-Message-State: AB4q+uFGVizvMo+ysggUNL3IMyciPQwrkx1u426NxcYdqMv1zlOVrbji
	QjhIznkNNcv7vHjzSRZJ7wIzSOlUx24mM7LzJGkIDi4/gEDuf65GwLgI
X-Gm-Gg: AZFdTZeNCHYFa56cGULC8PBTj9OyC7f2E1/ikvBd7o0V4TWPUj0a6bbDpBMKOB8Px8P
	usme42ojbkhToOg/0014ylp//npsa2PuRhIJAF6Rz27RG5RYMg9wGlMo6YHmZCX5daNjm8DgtXb
	S5LA5j66qZNvmjrAtGh3rTE4iB5cKoo4xIycFIfkKrzk1EPVi7Kol+IgF+V84ZWFc5sDkiKw949
	6UobOLDe/xkZK45O0++VTEYEEYk2AQdeGt4U4geo4kO5Sl8idc2e/dePeUsi6ZCnFFSwnayP5+9
	6H1iYQZwiauqPo2yCD1Vnt2H6GuJgtzZ4CBs9uNtKsbJiCbDrmiu1JlHfePPiruDVZgHfXvPylH
	2V9acfm8QibPk60DuHMUiGjrm9N9dellCrQZxMVOLn2ZcT2vk6YTC5kJOuC1xJXHPJnjfFuIOjs
	QfdJR5Wa4ngAI0nC8Jk6hqOKID5uzwDw4/EYxLhCUxXYJv+ay/r4z+sPoSjCYRfs4Y5ODzakAyc
	TwW/CK2VOjU/Ga8SdGXx3qCe7v5wwt9RQPgBGJmGvr7/sLVmC7f8JGu7NMQ6Y8aOdf50iFoRxw4
	dyuosQbdY6vZvmB6PXppALmIk4npeLMOSadr
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr42387455eec.5.1798696395340;
        Wed, 30 Dec 2026 21:53:15 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm44510234eec.17.2026.12.30.21.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:15 -0800 (PST)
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
Subject: [PATCH v2] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Thu, 31 Dec 2026 13:53:08 +0800
Message-ID: <20261231055308.2177548-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215316_594736_23AA9512 
X-CRM114-Status: GOOD (  15.25  )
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

aspeed_acry_probe() registers aspeed_acry_irq() via devm_request_irq()
before enabling the clock, initializing done_task, and allocating the
DMA buffer. In aspeed_acry_remove(), crypto_engine_exit() and
tasklet_kill(&acry_dev->done_task) run without freeing acry_dev->irq.

As a result, aspeed_acry_irq() remains active across tasklet_kill(),
dmam_alloc_coherent() teardown, and devm_clk_get_enabled() clock
disable during devres unwinding. An interrupt arriving during removal
or probe error can access unclocked registers and re-schedule
acry_dev->done_task after tasklet_kill(), leading to a use-after-free
after devres releases acry_dev.

Switch to request_irq() and free_irq(), moving request_irq() to right
before aspeed_acry_register() (after the clock, crypto engine, tasklet,
and DMA buffer are initialized) and killing done_task on late probe
failure. In aspeed_acry_remove(), keep crypto_engine_exit() first so
in-flight and queued RSA requests drain while the IRQ and tasklet are
still active, then clear ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER
and call free_irq() before tasklet_kill().

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 2f1cf4e50c95 ("crypto: aspeed - Add ACRY RSA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Keep crypto_engine_exit() before freeing the IRQ and calling
  tasklet_kill() in aspeed_acry_remove() so in-flight and queued RSA
  requests can complete instead of stalling crypto_engine_stop() for
  10s and leaking engine->kworker.
- Clear ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER before freeing
  acry_dev->irq.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since aspeed_acry_remove() always frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230153458.1757591-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_ACRY=y,
  make W=1, 0 warnings). Reproduced pre-fix KASAN use-after-free in
  aspeed_acry_done_task and verified 10/10 clean iterations with v2
  in QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/aspeed/aspeed-acry.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/aspeed-acry.c
index 7ef7013..46c1eaa 100644
--- a/drivers/crypto/aspeed/aspeed-acry.c
+++ b/drivers/crypto/aspeed/aspeed-acry.c
@@ -729,11 +729,6 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 	if (acry_dev->irq < 0)
 		return acry_dev->irq;
 
-	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
-			      dev_name(dev), acry_dev);
-	if (rc)
-		return rc;
-
 	acry_dev->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(acry_dev->clk)) {
 		dev_err(dev, "Failed to get acry clk\n");
@@ -772,15 +767,22 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 						 GFP_KERNEL);
 	if (!acry_dev->buf_addr) {
 		rc = -ENOMEM;
-		goto err_engine_rsa_start;
+		goto err_tasklet_kill;
 	}
 
+	rc = request_irq(acry_dev->irq, aspeed_acry_irq, 0,
+			 dev_name(dev), acry_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_acry_register(acry_dev);
 
 	dev_info(dev, "Aspeed ACRY Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&acry_dev->done_task);
 err_engine_rsa_start:
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 clk_exit:
@@ -794,6 +796,9 @@ static void aspeed_acry_remove(struct platform_device *pdev)
 
 	aspeed_acry_unregister(acry_dev);
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
+	ast_acry_write(acry_dev, 0, ASPEED_ACRY_INT_MASK);
+	ast_acry_write(acry_dev, 0, ASPEED_ACRY_TRIGGER);
+	free_irq(acry_dev->irq, acry_dev);
 	tasklet_kill(&acry_dev->done_task);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


