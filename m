Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7EF606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lVvqnS07;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z1rCr1ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wbeg1IoejhUpbOA179AG1+teivVMYmN+IsQl+auOg6M=; b=lVvqnS07ZqxeDh
	RgS5v443U+wKrPzIeICFRptdGlLrHEkYR5AeFx1BseI5ISJ45gWIYxvYP9Vj/Hcnv04GieLuAtUHC
	XOZhEn3AWRHwvovJNdllzTrSNQ7CjWV1HM9lgxdmjBhg1/tdiwr+W3uS41ljPRsCNcthaGI4buQo/
	H9AKj1SdYkmYIV40G+wgMNkNr7lPpIfg0CtdNx+afuC+QfcrWnx4kq0ymDasWWnNaXZdScuc+iHpi
	8ScNhzYFFI8USoRnM1FcZ/MMczKOR32KGU6SYkS6ehH9dlHeI/ocRvdfTobZL5uU3vH49wjMDj8Zi
	c7oxAjP0tJP38dpkAI+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7E-00000003JNb-0ZXk;
	Fri, 18 Dec 2026 17:51:36 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7C-00000003JMz-0ZxZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:51:35 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A897EC026E9;
	Fri, 18 Dec 2026 17:51:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 98B086044E;
	Fri, 18 Dec 2026 17:51:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D1B5103C1AF3;
	Fri, 18 Dec 2026 18:51:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616287; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Wbeg1IoejhUpbOA179AG1+teivVMYmN+IsQl+auOg6M=;
	b=z1rCr1ez95D4E9lvEiKR8FMxyDiTOzoODXZYWFxVOO5uax99R2hoJVzo6dXu7+Zr9hkGxx
	I7toiwNSX9/d2oUh7uneFLavBk5W9oDIaXZ3va39r0TqskrGlcyVuHYRe6AdJ1z8eJWBf7
	vbjH/bakIGJknsBdOKSAdIVT/RC9iZZIKOa3NqWgtHi4q8S01mZOo6LFzHeftDamW0rUvr
	VUymQZTKki3s3Ep4e/77PQquB2GOhBwn+Xe/1eJIDlA3f/fOjwxJzdEJ7663LXgJViOZKv
	4K30E8645Vo1I3Pz9VVpTeDYUx9KnTu/PW/0Kcnb+iHVZMJLc0aEhgehgA2sDQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 18:51:15 +0100
Subject: [PATCH 1/2] gpio: nomadik: make nmk_chip->lock a raw spinlock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_095134_536181_771CBFD8 
X-CRM114-Status: GOOD (  12.77  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irq_chip callbacks cannot sleep, so they cannot grab nmk_chip->lock
which is a sleeping spinlock with PREEMPT_RT=y.

The (naive) fix is therefore to turn it into a raw spinlock.

nmk_chip->lock is protecting tiny critical sections accessing hardware
registers. It is all quick and straight-forward code.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/gpio/gpio-nomadik.c       | 14 +++++++-------
 include/linux/gpio/gpio-nomadik.h |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index dfb74a05c965..eb2bccede0be 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -157,14 +157,14 @@ static void nmk_gpio_irq_maskunmask(struct nmk_gpio_chip *nmk_chip,
 
 	clk_enable(nmk_chip->clk);
 	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
-	spin_lock(&nmk_chip->lock);
+	raw_spin_lock(&nmk_chip->lock);
 
 	__nmk_gpio_irq_modify(nmk_chip, d->hwirq, NORMAL, enable);
 
 	if (!nmk_chip->is_mobileye_soc && !(nmk_chip->real_wake & BIT(d->hwirq)))
 		__nmk_gpio_set_wake(nmk_chip, d->hwirq, enable);
 
-	spin_unlock(&nmk_chip->lock);
+	raw_spin_unlock(&nmk_chip->lock);
 	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
 	clk_disable(nmk_chip->clk);
 }
@@ -199,7 +199,7 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 
 	clk_enable(nmk_chip->clk);
 	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
-	spin_lock(&nmk_chip->lock);
+	raw_spin_lock(&nmk_chip->lock);
 
 	if (irqd_irq_disabled(d))
 		__nmk_gpio_set_wake(nmk_chip, d->hwirq, on);
@@ -209,7 +209,7 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	else
 		nmk_chip->real_wake &= ~BIT(d->hwirq);
 
-	spin_unlock(&nmk_chip->lock);
+	raw_spin_unlock(&nmk_chip->lock);
 	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
 	clk_disable(nmk_chip->clk);
 
@@ -230,7 +230,7 @@ static int nmk_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 		return -EINVAL;
 
 	clk_enable(nmk_chip->clk);
-	spin_lock_irqsave(&nmk_chip->lock, flags);
+	raw_spin_lock_irqsave(&nmk_chip->lock, flags);
 
 	if (enabled)
 		__nmk_gpio_irq_modify(nmk_chip, d->hwirq, NORMAL, false);
@@ -252,7 +252,7 @@ static int nmk_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 	if (!nmk_chip->is_mobileye_soc && (enabled || wake))
 		__nmk_gpio_irq_modify(nmk_chip, d->hwirq, WAKE, true);
 
-	spin_unlock_irqrestore(&nmk_chip->lock, flags);
+	raw_spin_unlock_irqrestore(&nmk_chip->lock, flags);
 	clk_disable(nmk_chip->clk);
 
 	return 0;
@@ -669,7 +669,7 @@ static int nmk_gpio_probe(struct platform_device *pdev)
 	 * so we can simply convert the resource address, without remapping
 	 */
 	nmk_chip->sleepmode = supports_sleepmode;
-	spin_lock_init(&nmk_chip->lock);
+	raw_spin_lock_init(&nmk_chip->lock);
 
 	chip = &nmk_chip->chip;
 	chip->parent = dev;
diff --git a/include/linux/gpio/gpio-nomadik.h b/include/linux/gpio/gpio-nomadik.h
index 44c47645649c..bea1cfeae907 100644
--- a/include/linux/gpio/gpio-nomadik.h
+++ b/include/linux/gpio/gpio-nomadik.h
@@ -54,7 +54,7 @@ struct nmk_gpio_chip {
 	struct clk *clk;
 	unsigned int bank;
 	void (*set_ioforce)(bool enable);
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	bool sleepmode;
 	bool is_mobileye_soc;
 	/* Keep track of configured edges */

-- 
2.56.1


