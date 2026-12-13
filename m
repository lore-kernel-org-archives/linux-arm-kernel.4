Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A45C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MiVvO8tJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZUNjL5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=; b=MiVvO8tJW+HpJc
	mwHX1+fJySlw5x4uwYz5WVT8acTUsn9n4oAkX7WTezBG8jTBs53PLc0JZI1R255ta5QSM7qgXxRRM
	mHEjoIrRB9hAq8/EgIYlngQL2Yv8V2zz9R8gPVT1/trSzQW0yp9tApKpDAdarYUsiTHklKz2kD9wf
	ny1XD2x5m6eGVxnDsLbFMyda0wtLKj8WYtVlePixGCldEMi86wPeKR4fOB7FOd2dHaPJIDzvuL6qK
	eNBcPCyDq2I9heKJz2WGwx6Zzto8izKn91FbknwXoRMCsWsB4b54lo4Wsfuq6FLbpUXhZsWpLF8mW
	4GB0nMyOXmJwtcipS1Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcikr-00000004oeG-181A;
	Sun, 13 Dec 2026 12:32:41 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciko-00000004odU-1bIV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:32:39 +0000
Received: by mail-pj2-x05.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so444383a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165157; x=1797769957; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=qZUNjL5ajIuaCAI4HuPovufxZACT7+IS20QhlRopSrwxbakX3ORr1dmgtIbUflS3eF
         GbxmJiwGaM/JROXfG32e3/2/xH6yOEeDY/uuRksrxe8HodcLGHUCEZlMJTe1DM2Xb9Ug
         +hp8X37R86QNqhjraEDE5ha8kJRMzh/lRDVwKMu9FS3ab+ub9fVPhKnPj0qbXm5WJ/fo
         izX89LI8IhNeIgvBK9IbaxujCYo8nlPEr+mHzRVfYFkLE8QcYUIZaq++5uDMRn9NszB9
         lhPlBwJ2J+amXWmSwioWA5tcmAQTKXqhzxmJ7AuaEMF4NFDfHHdsigYCp78F0IhZKpKU
         0uNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165157; x=1797769957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=BfUqEyRt6NJUZm/LAplk3CxaXROpn23KW1GQJInndhFc8MsPVk5YEO/Bf3kAWlv4pH
         nLG1+oDIBzD4WgFVsUXeoqv6zhjXMfYn/QAdrphHhcbb3u6uBxR0/V/e8bvBfuElRN0X
         WaD8nlb50PckQXaVGbS/wUEIiNrUbHsMOZCLqNUZXbI/tK8+3NC4nJRymVIvfcQobL1K
         lWaX+jQ3q8F3ipKX928zQ+I38drIqaR9y24jpw0Dt/snWwl5tSj8UiR3ZtFIs5qpWg0I
         jeDMGVMj13Rq0adaVmewZ5+EpuHg9k3Rna/DlJDifgxuF8KO5P9FuRchxCYNeCcFde++
         HOWQ==
X-Forwarded-Encrypted: i=1; AL+hErH/R7W8LiH4BwX5vl4i9IW4CoSu3ueg0Yto7Ksj2GDBPi+5FnsGiMN/k4LrQubu4rmc71Qv9UZCx5FFiJaQvp5a@lists.infradead.org
X-Gm-Message-State: AB4q+uGhk10XzeiB8R6Q2TP70gVPXLgJNeXKH9dD0a+SUHWSFzRzZo6M
	Wl9iF/k00TfC3tA1wwCHN2WV5rK+LCBmgQejfIkJYz0z2uUHYz1gj3C/
X-Gm-Gg: AZFdTZdobxV16gGUxVXmb0ypyp6njFo6Fj7UyWeD5jXAb8NAByypSAM9MLy7BeQRZ/s
	XIq/w0i5ZlTydlq0DMBoXOv/tEjuKzLpM+2Gg4g6jdKBIJQjI2drd4DANYiceSC8K2s7CFe0UIU
	qnNEZv0fIE8jXOCH98Nd/ENp9CnUyS0tYfOJWXeFIcvilP6x1gkTH+92Z0zzK+0wX2dy8beTtm+
	f24f+dnXQU8K3cef14Qv+XL1ZuskTzecfvecfCmD3ZA9x9UTYzh1+g0aMMLMq3E86vGPGEKG4PC
	gUXeduNTsZPTGxQ/vgCMXJ0YK1DqmtchR7HwhrCHQ7Ljq5vaS5+xMCcVrlMv8/Mwozbx/Na2oxo
	x5OZN9tQzK3JDBieX2IhaaChu5LqiujUp6kKllgBK+ts9SABeAFAPik33cR7oZTQqXyRD7EjA68
	5v5X4UyUS2ODOvvu7s/Vemi8S4rengT7RLdXLE2ejknnQSH6Q+R1dKhHbByHtAZZbl05VgoJURI
	vTVwGeA6mZYY1BBOhE0McCWM2pVKir2w00SAQq0A8+vjufFEzauMul+c6AHbOfwFSbtMo+VvVFO
	jXRRliFa8UOwEr9IXTWdlr+QBLmerxV34A8ci9zJ
X-Received: by 2002:a17:90b:3fc3:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b8e05dfd4emr2777065a91.16.1797165157462;
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.167.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536080dsm1344187b3a.36.2026.12.13.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sun, 13 Dec 2026 20:32:22 +0800
Message-ID: <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_043238_424424_DBA1EAAF 
X-CRM114-Status: GOOD (  17.47  )
X-Spam-Score: -1.9 (-)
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

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads the
command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those register
accesses can sleep in hardirq context.  Set .use_raw_spinlock in the
regmap config; the MMIO bus uses fast I/O, which makes regmap select the
raw_spinlock implementation.  The critical sections only perform short
register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT builds
is unchanged.

The threaded-only pattern cannot be copied from meson-mx-sdhc.  The SDHC
primary handler only records error bits before waking its thread, while
the SDIO primary handler captures the command response and ACKs IRQS
under irq_lock; the SDIO thread then starts the next command or completes
the request.  A threaded-only conversion would move response capture and
ACK into the thread and needs additional guarantees for ARGU lifetime,
ACK semantics, timeout ownership and ordering before the next SEND.  Keep
the current state machine and make its existing hardirq context safe
instead.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Explain why the meson-mx-sdhc threaded-only pattern is not a drop-in
  replacement for this driver.
- No code change.

Link: https://lore.kernel.org/all/20261212055706.33695-1-shanshanzhang711@gmail.com/
---
 drivers/mmc/host/meson-mx-sdio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..b3eafed1826f 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -110,7 +110,7 @@ struct meson_mx_mmc_host {
 	struct clk			*cfg_div_clk;
 	struct regmap			*regmap;
 	int				irq;
-	spinlock_t			irq_lock;
+	raw_spinlock_t			irq_lock;
 
 	struct timer_list		cmd_timeout;
 
@@ -201,7 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	send |= FIELD_PREP(MESON_MX_SDIO_SEND_COMMAND_INDEX_MASK,
 			   (0x40 | cmd->opcode));
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -220,7 +220,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
@@ -406,7 +406,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	u32 irqs, send;
 	irqreturn_t ret;
 
-	spin_lock(&host->irq_lock);
+	raw_spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
@@ -419,7 +419,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	/* finally ACK all pending interrupts */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
 
-	spin_unlock(&host->irq_lock);
+	raw_spin_unlock(&host->irq_lock);
 
 	return ret;
 }
@@ -457,13 +457,13 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 	unsigned long irqflags;
 	u32 irqs, argu;
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	/*
 	 * skip the timeout handling if the interrupt handler already processed
@@ -633,6 +633,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		.val_bits = 32,
 		.reg_stride = 4,
 		.max_register = MESON_MX_SDIO_EXT,
+		.use_raw_spinlock = true,
 	};
 	struct platform_device *slot_pdev;
 	struct mmc_host *mmc;
@@ -660,7 +661,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	host->mmc = mmc;
 	host->controller_dev = &pdev->dev;
 
-	spin_lock_init(&host->irq_lock);
+	raw_spin_lock_init(&host->irq_lock);
 	timer_setup(&host->cmd_timeout, meson_mx_mmc_timeout, 0);
 
 	platform_set_drvdata(pdev, host);
-- 
2.43.0


