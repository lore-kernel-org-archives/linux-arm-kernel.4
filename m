Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1111B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 05:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OOBIgjwD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ii/d3qOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=; b=OOBIgjwDOZlM8B0XYhy2//OiAC
	z3TWA2dNNsxJ0+ipoyRTVDvvgzApMKZdh08afSE81FjxHJ1fNWxw+31bDMGpSRH9c/9K5G7QvXIaY
	9nko1Jc6ps3NhBsK2wbESvcgOHL3eKaiGV9yZ1Gc/qlZE7xXukwQSGLGRcbB8KoJonqQj00fKE2N9
	MC0Bl4PGqEsgnZHEkLa9TKkgVw2Fx1qtef7XIHkBWokFzYGqYP6WatiFw3Nu1p5HcZn6nyAty+x4G
	UKpivqrZ/iV8KUnDyCV44GqYafcfrrNf0Dqs/0h3tzYw29mYDT+iYuQNM4EIPmAaQfJPw0wYWRXy3
	2lmzO/HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcG6p-00000002ZRF-1bda;
	Sat, 12 Dec 2026 05:57:27 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcG6l-00000002ZQW-36gX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 05:57:25 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce1897021easo1408356a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 21:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055043; x=1797659843; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=Ii/d3qOpBtoppIaVqDYnT6Q3uXLFdiTf3N+44xLxNI+ixaLzKQNeyJTptTz0pXQ2jq
         Sxe8vS0emPN5Xz4rOZ3PpjoitwrRPt5hiPLJwgibpnX/Kw21Bonjo9ZLqcvW3brBZ55X
         mb/x3tW40Q2FM5di0J2x5TPOm9DD2TVgZaYyJlJESirPliZ1ux0feUE0ObbijjhIT7ce
         NcFp8XZ7JeYpY5nHqdJUoudKs6zHd3W2UFxcSA/EWb3Z5TfSSgDuX38dmK7ytpR//+Jy
         GqwbQdqN2z1oGxWCwFqtuNGM1uRsdqNNHQgaxyAfmO3QK1s1cIlRUxtXrbuVKa62aowO
         vOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055043; x=1797659843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=kKP+a4pEfOTv5E3b4rZkkCHIntrZqEayS5cQmbd5wjM19ygWVOFZecaaQEAnhZno/6
         +vqdoiIRE8Cgxt+wlOSHZgUNHp79Ho4FGkaFW+iSf03elTLPVKwa9RT4hyxgLCw0l1/m
         z7BVCdcdjCU31bM2OqmQTb9P47W4nVBv6rmMQMSIyyVnSdYqidKfBV8+k2iMweLGbgj/
         3H7LcNUqseZS5rCTZaYW/H6jCLFfqmxeQkMsSlmWcDfBGI8+oGVdJLd8E/Hb3kKfaFgf
         1dmOfxf1buTvOsXmP86gbYZXSNwHBLQLzm7n4v2jANkdOmqJ04DGpXFysGxmA1hAnN0l
         4BWw==
X-Forwarded-Encrypted: i=1; AL+hErFxheJMxyzmhiUHuuhBhXFhCMKZi4ctyYDuypIsvytCls1KrXyXqz95NvnIpRmv32KyEBuXLshYl9mn8UOVTXyA@lists.infradead.org
X-Gm-Message-State: APuU4Z8iUKHjH/wj2Mq9dXxj+UJVsBoaNhLBi99HxeBup/SDmETb4zDr
	x5WvkFtpnwk/jzcF6DcnylLKHgJpVm8fHSEswkLYUNhb82w0IUGQka+w
X-Gm-Gg: AZFdTZdLYwDLtQi0C3vjg+qpcqPE+g7a3bYeJzVs3y+aVFW2mu1PheEivXrk+fRKMFB
	hP8mo5BbjWtIhrFl2Jx2HcCSEdjZHSeDBMywRChlAEdWQqSD/HoScKk7A4TfwY97sbV/xOx/UWw
	jhfUaduxAlj23ObPi2kIryLXH789Vl8umuAeyIHxFS9oIX1ULJN0Ok+u4P8L20qImImxIH8cYcg
	5m9NLP3tNiF51rWNFc0s803bj4o7hEKzVtKmqOHIxs7uZkZvl8pkHG/mmN8cKdKFTYH7crvhV0L
	ztHIELZ+8dts5fptgiVt5/y30mOcMzYh3+FoJlZgKS4JR3rL4S6Z5v0VnWKh8S4aqpms7vgL2ez
	OHmHkQnwS/6SNBNxdplWV3Rs2c3eqfpuBPstPw+2ZoA+l25r+jd+MehJZlJoe4xti4zqo6i8FsV
	NdaDiSj0DZ6de0MhHinaey/Gl8Ed/FT9xatvQVPEscdHD+T5DzqgA7SenbK760W7n4XzMGZQKmu
	eZA1qrbqYOYYLbCUhs12lqZ/WiTtEZgmvi26F/EKnq/BwqCQB2bCiHKaiCeG7G2KzOh/FE9Ov1y
	V2/tIsfIH8jJBDWinnZ48SQD/ZwcV5+Vc5Ej/1kiDyg4/KgK5UVnCFZ18157kBcVl+vekmL97Da
	968uQ3zfw2/Hl0GRMwjO8Zg==
X-Received: by 2002:a05:6a20:c885:b0:41b:6817:2878 with SMTP id adf61e73a8af0-42340b23a57mr43558637.12.1797055042573;
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm2858598a12.19.2026.12.11.21.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:57:06 +0800
Message-ID: <20261212055706.33695-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_215723_847312_FB56C2C2 
X-CRM114-Status: GOOD (  15.17  )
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
in hardirq context.  It reads the IRQ status and command state, reads
the command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
register accesses can sleep in hardirq context.  Set .use_raw_spinlock
in the regmap config; the MMIO bus uses fast I/O, which makes regmap
select the raw_spinlock implementation.  The critical sections only
perform short register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
builds is unchanged.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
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


