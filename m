Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7AF606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yxwFfP3b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3fe3X3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P1AT7oz2yaix14bADBzVQ/zwkzIqxbNaccl4m4hCwOw=; b=yxwFfP3bdpa6cy
	9qouUPdNa562Oocnz5w8S0bCC2mReJWuyMOLnjhDD+Xv2/yoB+EUkejD8GSBfrCjQbpjvDWxZzAtM
	b1rfbtxB+oungZ5r32qzcjPojye3vU4pnL7HZyHBM8X6AtZxpDyQc/Sez/WwgSNSrPODxwfItgiIi
	Dmc4SVH2l0Z5k30LFmX1ivHAA6c7FV3VGIe7VxtRJEjxAE3oO6xRGWTfSx8yr1JNEMVLvjeA8p20E
	lcpi/E92WVtAEsayOF7+WJ6qZ7QBJn20MCQYGpd9jyubLrAm7RpkdyhF+4AjBlaVqiB6RPPjERCmo
	6jw+gfjx5ta1OCwWUemQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxBg-00000009QV1-2IFc;
	Tue, 08 Dec 2026 15:33:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxBe-00000009QUT-2sNn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:33:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 711EC439A5;
	Tue,  8 Dec 2026 15:33:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2D91F0092B;
	Tue,  8 Dec 2026 15:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743982;
	bh=P1AT7oz2yaix14bADBzVQ/zwkzIqxbNaccl4m4hCwOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I3fe3X3LMOqY+DuHzP7Wj6nOpw+Y0LCChqaJdc9c5S1iTs349Sog1CFAJ30P6C0pY
	 BetXQStySNsNywqR4CJgdZRKJdXWgJHcCTBj+Wo330lVkaJMs1Bup8/k9dxxAdmoNW
	 oiNzx8098aJRSPReMe1qzpJrQL4EXDmfcBEPLo9hEKbgRT9N27SZo5VuW0Qy4oOk04
	 tEdxrmGa3F5D/tdqg48k2bdRD65eC3fSNvsnpxIoRm71/axXf5Jlld+WAGq+g/C/b3
	 P/FJbEBZ8mWujIS69wivy2c9kfjDEMJ9jZ5Oll1SvYr7uDRDu/VDouKnG7E87qb5Ay
	 Y7VuvHYruaRbw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 06/11] pinctrl: imx: Serialise MMIO register updates with a spinlock
Date: Tue,  8 Dec 2026 15:30:20 +0000
Message-ID: <20261208153145.1241156-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pinctrl core does not serialise .set_mux() and .pin_config_set()
callbacks against one another or against concurrent .set_mux() calls.
On i.MX platforms that share mux and configuration registers via
SHARE_MUX_CONF_REG or share general-purpose select-input registers,
concurrent read-modify-write sequences in imx_pmx_set_one_pin_mmio(),
imx_pinconf_set_mmio(), and the GPIO direction callbacks can race and
overwrite each other's updates.

Add a raw_spinlock_t to struct imx_pinctrl and hold it across MMIO
read-modify-write register updates.

Fixes: 94176faf279b ("pinctrl: imx: work around select input quirk")
Closes: https://sashiko.dev/#/bug/linux-ccaf34b8-b920-49e6-a8b2-363ee2e9785b
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Frank Li

 drivers/pinctrl/freescale/pinctrl-imx.c     | 10 ++++++++++
 drivers/pinctrl/freescale/pinctrl-imx.h     |  2 ++
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c |  3 +++
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c |  3 +++
 drivers/pinctrl/freescale/pinctrl-vf610.c   |  3 +++
 5 files changed, 21 insertions(+)

diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
index 1f127b1b91d3..c5a9409a7f1b 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx.c
@@ -168,6 +168,7 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 	const struct imx_pinctrl_soc_info *info = ipctl->info;
 	struct imx_pin_mmio *pin_mmio = &pin->conf.mmio;
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	unsigned int pin_id;
 
 	pin_id = pin->pin;
@@ -182,10 +183,12 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 	if (info->flags & SHARE_MUX_CONF_REG) {
 		u32 reg;
 
+		raw_spin_lock_irqsave(&ipctl->lock, flags);
 		reg = readl(ipctl->base + pin_reg->mux_reg);
 		reg &= ~info->mux_mask;
 		reg |= (pin_mmio->mux_mode << info->mux_shift);
 		writel(reg, ipctl->base + pin_reg->mux_reg);
+		raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 		dev_dbg(ipctl->dev, "write: offset 0x%x val 0x%x\n",
 			pin_reg->mux_reg, reg);
 	} else {
@@ -217,10 +220,12 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 		 * The input_reg[i] here is actually some IOMUXC general
 		 * purpose register, not regular select input register.
 		 */
+		raw_spin_lock_irqsave(&ipctl->lock, flags);
 		val = readl(ipctl->base + pin_mmio->input_reg);
 		val &= ~mask;
 		val |= select << shift;
 		writel(val, ipctl->base + pin_mmio->input_reg);
+		raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 	} else if (pin_mmio->input_reg) {
 		/*
 		 * Regular select input register can never be at offset
@@ -390,11 +395,15 @@ static int imx_pinconf_set_mmio(struct pinctrl_dev *pctldev,
 
 	for (i = 0; i < num_configs; i++) {
 		if (info->flags & SHARE_MUX_CONF_REG) {
+			unsigned long flags;
 			u32 reg;
+
+			raw_spin_lock_irqsave(&ipctl->lock, flags);
 			reg = readl(ipctl->base + pin_reg->conf_reg);
 			reg &= info->mux_mask;
 			reg |= configs[i];
 			writel(reg, ipctl->base + pin_reg->conf_reg);
+			raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 			dev_dbg(ipctl->dev, "write: offset 0x%x val 0x%x\n",
 				pin_reg->conf_reg, reg);
 		} else {
@@ -852,6 +861,7 @@ int imx_pinctrl_probe(struct platform_device *pdev,
 	imx_pmx_ops.gpio_set_direction = info->gpio_set_direction;
 
 	mutex_init(&ipctl->mutex);
+	raw_spin_lock_init(&ipctl->lock);
 
 	ipctl->info = info;
 	ipctl->dev = &pdev->dev;
diff --git a/drivers/pinctrl/freescale/pinctrl-imx.h b/drivers/pinctrl/freescale/pinctrl-imx.h
index 8fa7e1e2521d..0d33584fa710 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.h
+++ b/drivers/pinctrl/freescale/pinctrl-imx.h
@@ -12,6 +12,7 @@
 #define __DRIVERS_PINCTRL_IMX_H
 
 #include <linux/pinctrl/pinmux.h>
+#include <linux/spinlock.h>
 
 struct platform_device;
 
@@ -79,6 +80,7 @@ struct imx_pinctrl {
 	struct imx_pin_reg *pin_regs;
 	unsigned int group_index;
 	struct mutex mutex;
+	raw_spinlock_t lock;
 };
 
 struct imx_pinctrl_soc_info {
diff --git a/drivers/pinctrl/freescale/pinctrl-imx7ulp.c b/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
index 063805daee03..b44bbc77ab4a 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
@@ -263,18 +263,21 @@ static int imx7ulp_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
 	if (pin_reg->mux_reg == -1)
 		return -EINVAL;
 
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg = (reg & ~BM_OBE_ENABLED) | BM_IBE_ENABLED;
 	else
 		reg = (reg & ~BM_IBE_ENABLED) | BM_OBE_ENABLED;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/pinctrl/freescale/pinctrl-imx8ulp.c b/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
index 88af25b0d48e..a869de92aeba 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
@@ -222,18 +222,21 @@ static int imx8ulp_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
 	if (pin_reg->mux_reg == -1)
 		return -EINVAL;
 
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg = (reg & ~BM_OBE_ENABLED) | BM_IBE_ENABLED;
 	else
 		reg = (reg & ~BM_IBE_ENABLED) | BM_OBE_ENABLED;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/pinctrl/freescale/pinctrl-vf610.c b/drivers/pinctrl/freescale/pinctrl-vf610.c
index 77d077618782..930e414ca8d7 100644
--- a/drivers/pinctrl/freescale/pinctrl-vf610.c
+++ b/drivers/pinctrl/freescale/pinctrl-vf610.c
@@ -295,6 +295,7 @@ static int vf610_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
@@ -302,12 +303,14 @@ static int vf610_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 		return -EINVAL;
 
 	/* IBE always enabled allows us to read the value "on the wire" */
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg &= ~0x2;
 	else
 		reg |= 0x2;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


