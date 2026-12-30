Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6121606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVjIK3Cr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzFC6nPp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=; b=MVjIK3Crm5b54nsThEtl5cwX4m
	hFrJ2IROIDSzsQ0WPIjrk3Pkt1hb2n7+Bx9YW1mtYTpqRaKpF3gnSgbPNlAi67ryJYtgThqMW6e41
	1lbu3ETHsHEx3Bvhncypv5nE14dF62ymXTAR6v/rJxEnOOq7AW1lAKkbX9o6t41NviwE106bUrp70
	nYOX3+pvQ2QsKXW3lolSeWbYvOpTf7NyzfFxqxp6pKosY1Jsa/x3g2yLsNi13l5abncqKdBfiZW9R
	qROk4HWaXSKDSXqz6amrkMbKuKArhUpN40E6XWoVoL89e1eDkq6nLQiWvGqsmzbVJvnHosWCBizwm
	w6tfHXLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivhk-00000005yex-3Gev;
	Wed, 30 Dec 2026 15:35:08 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivhi-00000005yeS-01ha
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:35:07 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso4537809a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 07:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644905; x=1799249705; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=HzFC6nPpn4qOgYvAGjMZ6y3eiURC/tk7+UCS/EI5CAiUCyvX5RnGuaU7B0vNpiHeyJ
         ENBJyGEbJsXqxpFWd4p2Ubrpcb2igNUXTaDBnder5aQtWRIKnXu8PSLWYSNob2lPs2qV
         bECSeRKd9g9475l+5N/q/RsBCmxYgXH+hWtCJ23dTgO/pNC3W36B/cwG9heEWv5Bzdwr
         nV71S4VTi2X8/dxoOqsHA1Aq8CfoRvZOHASPoLqUCai6uHKv0Pby6qGCWuoIJtiT3S58
         Egm+FwufujADzL7H2UpDL3fw+vyh2AEIH7A4OVULNOULzZnLPeTFJy7kdeHe9eBdaL/i
         +lZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644905; x=1799249705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=BIW1/Aik88Q6nOqFczC8DXYivbnbbujJvTPDnH2Lm+K8Pq+iNscuGJVOS9aIuGmRZQ
         vc0npHB+AIJrsBjj5UrXMakS+/gBLQy2R3m5jSH382ZzOm61P3/vX+X36Zhxy3++Cgkv
         oyyZEpAQoZHL7fR6KFeRvcTpBOwggdOlAoNv1DUySzRtAOfOYvh1icZ5kDZxNn3vR9Pm
         nxl3H2j+vJOFgGUSWDhOLZSUjCsdeXQwpASGkRQTl8ijE+JDpYK3aUHb9AnyD9HKZU1x
         W1cqwFaMj5C3H3VAtoHCDpoFfSzP4sOFUEKrKecKfSqzrw70kVwe6AqRLyojVaVldTEM
         JwnQ==
X-Forwarded-Encrypted: i=1; AL+hErHvnDvmu5CKH9jDd+065rawhUZoUjfu2yzb684bUnmL1TjEDCgWUKXI/v4vFhHLFZStpQAtoDIKJubrLXawUeTx@lists.infradead.org
X-Gm-Message-State: AB4q+uE1nkTonMqEB1j4/uKXj4I/zBMtSGgPIOWL/6Ft+va106ZSaJR+
	mdlEOlRSn/Zrznvd3YoEcmn9P7vhzIbDUzqr+xSHqkBNsd+Y6XifgJfC
X-Gm-Gg: AZFdTZeIsIBjTn5CLD4GrT5g83Tvc+6NFt8bM2bQM8kw6/Xynaj4CePddiIwlabBJtp
	kvF2Cl3f/BPKaYGCUCKA5PvC1RUVawhQHhYq6VN/QrdteHHhF9W7crrsKqYqyPaOFyKCC7McQ6u
	oVcC1qs3PFQQeXmLVNnHL6H1z50jYQwBgJf0vYw8VbD/ZiFt3+9u29sjChnjYtSL2OAghZ3IU0Y
	TIbTLVA3VublIRg1Dv5q3zXsepEYwRaLwICHBdH3CdT6KZdzdUkNEwBnc9haVS5Eh3hW1M4ObzB
	+p1QApsFiY9GzkF7s0H3dkpoHi+rHbSoN+F1ASxpjFAeV4OAMlyL9d2LMcyM1duIdRQgIBtc2N+
	EKhadfVRYDqnjxwf1XW/Vu/9umwXkVQ2Nmo1gzZtnFo8vYyp7PW03QEoKh2ctiZmF1WbYQWbnY7
	kG3Mo/kFy7W40D/vfbu+fRS8/LrQL0iaNr9+hb1H9bjfLVwQ/cxqbo00KHN71L57xE1bjISFLvu
	9nqHFuaIkpS7zCwX782VFATjKqwk7Mc3XpX7oAxZpK0s3WYP3TwAE0ShDAVyf0d9pia7gXaLdRm
	FqDYngPCp0e/viMHmC9CWEugGEdvb0sSeIU=
X-Received: by 2002:a17:90a:e70e:b0:3bb:c3a0:bdf9 with SMTP id 98e67ed59e1d1-3bbc3a0bf54mr21044945a91.18.1798644904865;
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm60719630a91.0.2026.12.30.07.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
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
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Wed, 30 Dec 2026 23:34:58 +0800
Message-ID: <20261230153458.1757591-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_073506_072476_65845715 
X-CRM114-Status: GOOD (  12.41  )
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

Move devm_request_irq() to right before aspeed_acry_register() (after
the clock, crypto engine, tasklet, and DMA buffer are initialized),
kill done_task on late probe failure, and call devm_free_irq() and
tasklet_kill() before crypto_engine_exit() in aspeed_acry_remove().

Fixes: 2f1cf4e50c95 ("crypto: aspeed - Add ACRY RSA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_ACRY=y,
  make W=1, 0 warnings). Reproduced pre-fix KASAN use-after-free in
  aspeed_acry_done_task and verified 10/10 clean iterations post-fix
  in QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/aspeed/aspeed-acry.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/aspeed-acry.c
index 7ef7013..9ab0892 100644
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
 
+	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
+			      dev_name(dev), acry_dev);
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
@@ -793,8 +795,9 @@ static void aspeed_acry_remove(struct platform_device *pdev)
 	struct aspeed_acry_dev *acry_dev = platform_get_drvdata(pdev);
 
 	aspeed_acry_unregister(acry_dev);
-	crypto_engine_exit(acry_dev->crypt_engine_rsa);
+	devm_free_irq(&pdev->dev, acry_dev->irq, acry_dev);
 	tasklet_kill(&acry_dev->done_task);
+	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 }
 
 MODULE_DEVICE_TABLE(of, aspeed_acry_of_matches);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


