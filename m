Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1EE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1xSjuToE;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UfGabS7z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kPLbZ0/nQtukTLhiXEMh9Z6y2AKGF4cBx5Z6DgZLLeY=; b=1xSjuToELvVkRu
	jg/ti5aGLsevBWKSuTsZdDUuAP1SuzwrE5I8KOLoWvoPcWD3bdI9CpD41BbW2R3iU6+/ltfuefwTB
	VjKqTgMi0B4GT4jlnVctq4qYxvluhBXdA0q7KZqCzRF8j3dne5K21i8k5+ICDGcExcpVBs6tJxq5+
	B5jEPeo5dr9WH/z1boHMHR4PGB/J8g7gbO4NeDyGXbJFl1heDjSZI17hG4OltaDUDtr5MNyQ9UOVy
	tzdcg4CTQ46oR6l/Z+Ky3UeUwNdPNIP+NUcoAFEDzkmdkwLaYmZPdwwvR2tVMpwrcooi8BJPeeJSi
	jswgbvBOLljm6Kl40UJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7S-00000003JSP-228B;
	Fri, 18 Dec 2026 17:51:50 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7J-00000003JOd-0ZnB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:51:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5C37B4E41A26;
	Fri, 18 Dec 2026 17:51:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21ADB6044E;
	Fri, 18 Dec 2026 17:51:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1B83F103C1006;
	Fri, 18 Dec 2026 18:51:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616293; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kPLbZ0/nQtukTLhiXEMh9Z6y2AKGF4cBx5Z6DgZLLeY=;
	b=UfGabS7zRguRGtmNPNQC3TO4NTgAwROtqL0bvwceL0x6D1rg27C7iYXZnnQ4QmrSVfECTe
	G7oxUOEjK/VNUga/nRDjS2i9An5Ij5PkY6dPo0xVYKbzBoCLqhVFpwP6CWA7M+MajP/8az
	TZdE57tI9ET5F09NzDipS30DCMgYLthj8psL4EMGUo2JloF5KD12WWDATGUz7Xc6fUWvfd
	qPDGhAss83S49MdL75Ww0XR1JWwWRB0pdBiVNjTwtPaGvF4pEwAi2G/5TXrsSkmoOfn3up
	MJpW4wz9g6YwdoOfTmZbjiMoyOnp5hOrWT6/c1oUeBlFC36xhqMNK4N70bkfCA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 18:51:16 +0100
Subject: [PATCH 2/2] gpio: nomadik: only take the sleep mode lock if there
 is a sleep mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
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
X-CRM114-CacheID: sfid-20261218_095141_470236_BF3EB07B 
X-CRM114-Status: GOOD (  28.19  )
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

nmk_gpio_slpm_lock is a static spinlock which serialises accesses to
some registers. Those registers are for sleep mode and wakeup config.

The EyeQ5 platform doesn't have those features but it still grabs the
spinlock anyway. This causes trouble on PREEMPT_RT kernels which cannot
have sleeping spinlocks in irq_chip callbacks. The lock in question is
acquired in nmk_gpio_irq_maskunmask(), which is used by irq_chip
callbacks irq_mask, irq_unmask, irq_shutdown and irq_startup.

Make the nmk_gpio_slpm_lock spinlock optional by putting its pointer in
match data for st,nomadik-gpio but not for mobileye,eyeq5-gpio.

Also, nmk_gpio_slpm_lock is moved from pinctrl-nomadik to gpio-nomadik.
The goal is simpler code: pinctrl-nomadik cannot be compiled if
gpio-nomadik isn't because PINCTRL_NOMADIK selects GPIO_NOMADIK.
The reverse is not guaranteed. That way we can drop the #ifdef and only
define it once.

If Nomadik/U8500 platforms want RT support, this won't be enough.
It only helps the EyeQ5 platform.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/gpio/gpio-nomadik.c               | 58 +++++++++++++++++++++----------
 drivers/pinctrl/nomadik/pinctrl-nomadik.c |  2 --
 include/linux/gpio/gpio-nomadik.h         |  4 ++-
 3 files changed, 42 insertions(+), 22 deletions(-)

diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index eb2bccede0be..00bec5ae383e 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -24,6 +24,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/of.h>
 #include <linux/pinctrl/pinctrl.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -35,10 +36,6 @@
 
 #include <linux/gpio/gpio-nomadik.h>
 
-#ifndef CONFIG_PINCTRL_NOMADIK
-static DEFINE_SPINLOCK(nmk_gpio_slpm_lock);
-#endif
-
 void __nmk_gpio_set_slpm(struct nmk_gpio_chip *nmk_chip, unsigned int offset,
 			 enum nmk_gpio_slpm mode)
 {
@@ -153,19 +150,21 @@ static void __nmk_gpio_set_wake(struct nmk_gpio_chip *nmk_chip,
 static void nmk_gpio_irq_maskunmask(struct nmk_gpio_chip *nmk_chip,
 				    struct irq_data *d, bool enable)
 {
-	unsigned long flags;
+	unsigned long slpm_flags, flags;
 
 	clk_enable(nmk_chip->clk);
-	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
-	raw_spin_lock(&nmk_chip->lock);
+	if (nmk_chip->slpm_lock)
+		spin_lock_irqsave(nmk_chip->slpm_lock, slpm_flags);
+	raw_spin_lock_irqsave(&nmk_chip->lock, flags);
 
 	__nmk_gpio_irq_modify(nmk_chip, d->hwirq, NORMAL, enable);
 
-	if (!nmk_chip->is_mobileye_soc && !(nmk_chip->real_wake & BIT(d->hwirq)))
+	if (nmk_chip->slpm_lock && !(nmk_chip->real_wake & BIT(d->hwirq)))
 		__nmk_gpio_set_wake(nmk_chip, d->hwirq, enable);
 
-	raw_spin_unlock(&nmk_chip->lock);
-	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
+	raw_spin_unlock_irqrestore(&nmk_chip->lock, flags);
+	if (nmk_chip->slpm_lock)
+		spin_unlock_irqrestore(nmk_chip->slpm_lock, slpm_flags);
 	clk_disable(nmk_chip->clk);
 }
 
@@ -194,11 +193,11 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	unsigned long flags;
 
 	/* Handler is registered in all cases. */
-	if (nmk_chip->is_mobileye_soc)
+	if (!nmk_chip->slpm_lock)
 		return -ENXIO;
 
 	clk_enable(nmk_chip->clk);
-	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
+	spin_lock_irqsave(nmk_chip->slpm_lock, flags);
 	raw_spin_lock(&nmk_chip->lock);
 
 	if (irqd_irq_disabled(d))
@@ -210,7 +209,7 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 		nmk_chip->real_wake &= ~BIT(d->hwirq);
 
 	raw_spin_unlock(&nmk_chip->lock);
-	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
+	spin_unlock_irqrestore(nmk_chip->slpm_lock, flags);
 	clk_disable(nmk_chip->clk);
 
 	return 0;
@@ -496,6 +495,20 @@ static void nmk_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 
 #endif
 
+/*
+ * Serialises updates to the sleep mode and wakeup registers against the
+ * glitch-free altfunc C sequence in pinctrl-nomadik, which temporarily
+ * overrides them, for all banks in the case of SLPM.
+ */
+DEFINE_SPINLOCK(nmk_gpio_slpm_lock);
+
+/* Match data is the sleep mode lock, if the hardware has a sleep mode. */
+static const struct of_device_id nmk_gpio_match[] = {
+	{ .compatible = "st,nomadik-gpio", .data = &nmk_gpio_slpm_lock },
+	{ .compatible = "mobileye,eyeq5-gpio", },
+	{}
+};
+
 /*
  * We will allocate memory for the state container using devm* allocators
  * binding to the first device reaching this point, it doesn't matter if
@@ -505,6 +518,7 @@ static void nmk_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 struct nmk_gpio_chip *nmk_gpio_populate_chip(struct fwnode_handle *fwnode,
 					     struct platform_device *pdev)
 {
+	const struct of_device_id *match;
 	struct nmk_gpio_chip *nmk_chip;
 	struct platform_device *gpio_pdev;
 	struct device *dev = &pdev->dev;
@@ -545,6 +559,17 @@ struct nmk_gpio_chip *nmk_gpio_populate_chip(struct fwnode_handle *fwnode,
 	}
 #endif
 
+	/*
+	 * NOTE: do not use device_get_match_data() here! gpio_dev might not be
+	 * bound to its driver yet, if we are called by the pin controller.
+	 */
+	match = of_match_node(nmk_gpio_match, dev_of_node(gpio_dev));
+	if (!match) {
+		ret = -ENODEV;
+		dev_err_probe(dev, ret, "populate: unsupported compatible\n");
+		goto err_put_pdev;
+	}
+
 	nmk_chip = devm_kzalloc_obj(dev, *nmk_chip);
 	if (!nmk_chip) {
 		ret = -ENOMEM;
@@ -558,6 +583,7 @@ struct nmk_gpio_chip *nmk_gpio_populate_chip(struct fwnode_handle *fwnode,
 
 	nmk_chip->is_mobileye_soc = device_is_compatible(gpio_dev,
 							 "mobileye,eyeq5-gpio");
+	nmk_chip->slpm_lock = (spinlock_t *)match->data;
 	nmk_chip->bank = id;
 	chip = &nmk_chip->chip;
 	chip->base = -1;
@@ -714,12 +740,6 @@ static int nmk_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const struct of_device_id nmk_gpio_match[] = {
-	{ .compatible = "st,nomadik-gpio", },
-	{ .compatible = "mobileye,eyeq5-gpio", },
-	{}
-};
-
 static struct platform_driver nmk_gpio_driver = {
 	.driver = {
 		.name = "nomadik-gpio",
diff --git a/drivers/pinctrl/nomadik/pinctrl-nomadik.c b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
index 617ad259f62c..728da1b33ca8 100644
--- a/drivers/pinctrl/nomadik/pinctrl-nomadik.c
+++ b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
@@ -211,8 +211,6 @@ struct nmk_pinctrl {
 /* See nmk_gpio_populate_chip() that fills this array. */
 struct nmk_gpio_chip *nmk_gpio_chips[NMK_MAX_BANKS];
 
-DEFINE_SPINLOCK(nmk_gpio_slpm_lock);
-
 static void __nmk_gpio_set_mode(struct nmk_gpio_chip *nmk_chip,
 				unsigned int offset, int gpio_mode)
 {
diff --git a/include/linux/gpio/gpio-nomadik.h b/include/linux/gpio/gpio-nomadik.h
index bea1cfeae907..1f1394498375 100644
--- a/include/linux/gpio/gpio-nomadik.h
+++ b/include/linux/gpio/gpio-nomadik.h
@@ -55,6 +55,8 @@ struct nmk_gpio_chip {
 	unsigned int bank;
 	void (*set_ioforce)(bool enable);
 	raw_spinlock_t lock;
+	/* Points to nmk_gpio_slpm_lock, or NULL if the HW has no sleep mode */
+	spinlock_t *slpm_lock;
 	bool sleepmode;
 	bool is_mobileye_soc;
 	/* Keep track of configured edges */
@@ -256,6 +258,7 @@ static inline void nmk_gpio_dbg_show_one(struct seq_file *s,
 
 #endif
 
+extern spinlock_t nmk_gpio_slpm_lock;
 void __nmk_gpio_make_output(struct nmk_gpio_chip *nmk_chip,
 			    unsigned int offset, int val);
 void __nmk_gpio_set_slpm(struct nmk_gpio_chip *nmk_chip, unsigned int offset,
@@ -266,7 +269,6 @@ struct nmk_gpio_chip *nmk_gpio_populate_chip(struct fwnode_handle *fwnode,
 /* Symbols declared in pinctrl-nomadik used by gpio-nomadik. */
 #ifdef CONFIG_PINCTRL_NOMADIK
 extern struct nmk_gpio_chip *nmk_gpio_chips[NMK_MAX_BANKS];
-extern spinlock_t nmk_gpio_slpm_lock;
 int __maybe_unused nmk_prcm_gpiocr_get_mode(struct pinctrl_dev *pctldev,
 					    int gpio);
 #endif

-- 
2.56.1


