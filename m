Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA226606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fxGhHwa/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQ23a55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=; b=fxGhHwa/xFPKU3
	85nryGw7cOPMaUq/s1E6Fx5c6wwP0yC2waCXsjGNs2TkdD2/zPa8OAa7tLF60ruT/HLQOpAK5WKnz
	vqehoD/nRwcY4G/Oi8DPcgBmoBdQJ89bFsF8OUOcPj7AceMfkQo1kLhNLRtO1cPRv2biXv0l/3UuR
	3oc+mm9VQVsuozJliVntrXx26eZ/G7N20xpvkq/vszs4PZ5o4v0wXJHD+/sk/yOb6/BStfINDrpHK
	Vk4vBSjPV2K0RpNVYKB/p1UxkuNeupJ/qStHbnmi78zl8s8XearZi4COZNxHznjZmUAuPtvLs/iQy
	rI4LjSIgluFSY1BBDg2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCx6-0000000C3ra-2bxF;
	Wed, 23 Dec 2026 03:23:44 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCx3-0000000C3pA-0NAo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:23:42 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso780485f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996219; x=1798601019; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=xZQ23a55pfLqz7WuFWbQSqNu7OmXGSvUKiX5gyS0oSEovvyWwblDU46Kdu7uicWCgu
         q7rBrZLsHYrIzEKHXrIvi4EfBqcSEwQqwqUqlweypaZr1queIXdsOq5nTwaqgjHAOsUO
         8umaR9gFpV+oke+wE0XA7azorBKsUjvD4IQH2YkMYHx42PWRgIY+9kuJmw6v5fon/D6F
         tOrznLqQ9HOEIUP83d3VStL24UA8qLXW5m7kuDm0ydOBFvJwNtow1Mct7Z03DN1PnwqC
         K4sbMNXJSVqTSIPV+fSPAx1CHL8Hl/p9DwyulkbHvsdGSwVnylB090CyCamNN7udnabI
         R/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996219; x=1798601019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=RwoWazNt2DQ2KtnbHrQTBLnnWYRKVI2FJxnbSSW8qE4ltUf3aOEzY8yANRMr+bluNX
         lMpCxhEr0eJC+250TuUlbT8B/c7P3EoRRJSjFAtg5dQES+xSIFsEn4ZkXAtfMyFe193U
         Kdztb4HxcTCX9oYWflwlcpDk1SQBiH5daSzmQgSxlzVJHrYE7QCfenRTRiShC+cOZoiu
         ri3GtD86yT7C+AWuByp2wSR5C8haZ3PtUOOwVg0RDG3xwMnZ87QGGZJUIWpSCnySiLOD
         k0IwqhtSxkzR9b/ZbDjOiQ87s+W3Jn8GLC3SsDH5DifrYYxHmvRT1Puo3gsCMnuYeyjc
         WjiQ==
X-Forwarded-Encrypted: i=1; AL+hErEKPbhS608kW+t4OzPyGd/KD9AAJ0Yj4epEuL0LuxPaCw2y18/UDCZjI67+fHpWADk9lIeLkMvoEdfySFYARXwG@lists.infradead.org
X-Gm-Message-State: AB4q+uERsbZ4gkrql5F7vgiZuCMe/0zPU4Ln0H7Uu9L01+TwCIPMrNk/
	6xNQo03M3vuDZflG3kReJaCr90oUeVKz1WytIJXeiKVn19ykRdkczvYF
X-Gm-Gg: AZFdTZcYubY6IA5E8vrKN7yRrko3JRMfcjj0fmt4GLabn+GEqVyeH72tPpe5aSSbA+G
	Aro3pLb3zW/KBpao3mzNJWPSVCLskQwmjziGto/7bPOfls66dGTbfl2wdjpcTOLUydWfLIoE5mN
	+8LHBmw7gxkDbVAmBpg4X5N9TSWUX57S1Z4/SCKLpLNnznTEYY9yv0kxawjwIN5AbhMPK0ltY9i
	6ZPQAqhsfXwLb75fBvivPFLeAMjqW6tagFKcsAV7mT6tLjL9zHdvtLlsAX8FK5FdHcNuwDxYCkL
	mCNfzV+ZbEp0ak1Tqqh3COb9F3jzzNKXHJWLzVLg01aTepio3CdFqVUl1QEUy2zBqbcEs298uAJ
	69AhW8NM843Ap5Eq081uM5Oss8+KLqQNevs9Pu+Wzt5wfC534wu/RjE675qhZJSHq8Nnz0EBMnp
	v2xBQmi9nDyNkjIYplYvKjOwwf1BYT4iaep9J40BMrJI29X2jUlpvI7wgZaFtbUy+/KypP5BC2v
	p3L1stU4eL15r0cK3C/ngM+4twYWdlJUEhgKSbTPSmQrytUQaEiFwMpv4rA+XOqqx1qn+QS4nm1
	9k6v34fyTKiOoSXIP/5URfRPw2BAjQH0IonOIzEn/Hq/Ge7g/rxHPGR3lXwG
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr7617501f8f.6.1797996219172;
        Tue, 22 Dec 2026 19:23:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread
Date: Wed, 23 Dec 2026 11:23:07 +0800
Message-ID: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_192341_142808_274DAE97 
X-CRM114-Status: GOOD (  17.54  )
X-Spam-Score: 1.5 (+)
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

The primary IRQ handler takes irq_lock and accesses an MMIO
regmap protected by its own lock. Both are spinlock_t locks,
which can sleep on PREEMPT_RT. Since the driver requests
IRQF_ONESHOT, the IRQ core does not force-thread this primary
handler on PREEMPT_RT, and those accesses remain in hard IRQ
context.

Use the default primary handler to wake the IRQ thread and keep
IRQF_ONESHOT. Move status reads, response reads and interrupt
acknowledgment into the IRQ thread, removing the command handoff
between handlers. The IRQ thread still reads the response before
acknowledging the interrupt and synchronizes with the timer
before starting the next command.

Found by static analysis. No runtime trace is available.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 1ee0d28db100..83ae13106092 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,7 +119,6 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
-	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -401,38 +400,23 @@ static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
 	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd = NULL;
+	struct mmc_command *cmd = NULL, *next_cmd;
+	unsigned long flags;
 	u32 irqs, send;
 
-	spin_lock(&host->irq_lock);
+	spin_lock_irqsave(&host->irq_lock, flags);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
 	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
 		cmd = meson_mx_mmc_take_cmd(host);
-		if (cmd) {
+		if (cmd)
 			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
-			host->irq_cmd = cmd;
-		}
 	}
 
 	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-	spin_unlock(&host->irq_lock);
-
-	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
-}
-
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
-{
-	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd, *next_cmd;
-	unsigned long flags;
-
-	spin_lock_irqsave(&host->irq_lock, flags);
-	cmd = host->irq_cmd;
-	host->irq_cmd = NULL;
 	spin_unlock_irqrestore(&host->irq_lock, flags);
 
 	if (!cmd)
@@ -681,9 +665,8 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
-	ret = devm_request_threaded_irq(host->controller_dev, irq,
-					meson_mx_mmc_irq,
-					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(host->controller_dev, irq, NULL,
+					meson_mx_mmc_irq, IRQF_ONESHOT,
 					NULL, host);
 	if (ret)
 		goto error_unregister_slot_pdev;
-- 
2.43.0


