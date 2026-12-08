Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8F2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tf1WqSqK;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GlYK3b8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=; b=tf1WqSqK3OSqP9
	/S6bi3434pPQS/DHtdOZy2E1cya3zijGWKfaI4rGz9gOFaInhOSfLksBG+aqhZXFoktpEAU8XqUv6
	/XC1xDDJMvRRhtl90G9Ki6L7ReHFAZrCMHrVynw7iSVYJ3a/zDnZRz1kBtbmNSiTZsq5r46B779d5
	ls2vVm64Qf2EOmKi7/cWR8F+wgZsPBGw7O7591jQxGLLzbU85BK5lcytMjLIRPCoqm209SugEVYD7
	VlZCZypbeB2J+iUHdJk0GCpwGHBOBPJbpNLmA5KB4OGmAvXg2o1SW/w6B2aZut9JbIKEvKsGgDkrA
	XXvXA/qUhSOjs3oNofmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrb-00000009xrJ-0k1Z;
	Tue, 08 Dec 2026 18:24:31 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrG-00000009xlX-0o7f
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:12 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so54791b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=GlYK3b8du81Glll/vxNgvWMxHDZ/trvWLGnlswsUdHIqwIUxJkk9ElOAvzd7RPP6nY
         BUwYqLFC5ILEWEfYWTavX6bqT89nbRT5wUuqvhF0CtP+W82v6ZEFHQgi/DDesPeJrYui
         tNhMwfr7MX7ujmC/dEwB4JuEZQ7WUdthdYYe24XsBH4OGLJscfEoz0giQe0GhtZk7eYW
         ntMXazllPPx8tIW1tduikKAVb4noaAsn370d50nefoTyOAT4laiavcA3JOc6PmY1jmCC
         pTYlHN8Ml2qLebARH5c8SkhZBzjDrSBAhkgo0Cuf6IJ15i4UraMTg+QgPYLPDMESMiVV
         B74w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=j0fEy2acrp2iXPLM9kpY5ymzUcMXBmwkzmzSIM8pYKkln2ZRSXQhTeF7zKjb0DxXFq
         buLrVEgqaem7jIAwSVP+UlZubUrOj+h7WsRnoubrFKwHgmAv3FCuzMlR9q9Gf13MqEu/
         KLj6sRJsb/0yFXqyPNZhcDD30oi95ED5nLyGODyPsfuvP2Lk7ddV3MFK98UALb9c7lm0
         NS99EHfiVUBTQ6mPKNYtIRpdshb3fmv8961upni80E4/f2P2t9w1+QpLiH93fsKSAN+k
         LpCHU3CSqHG+QJSRGiL1mtzEqVoN5tG59nwUhl1a0Xv+tB9fmb1HeaZm/a5KAMFb5VeT
         Yllg==
X-Forwarded-Encrypted: i=1; AL+hErH7LG4phZXxd4S4x9sF05rxSKBkoaNXL3E+h+sUv0qGGDQMB2s+2bQFnZ7nFvwiYjz8HGYnY+CH0htF33K3v2WQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHJpqj9x9RhmiQPrTvRL74ajMtVnLDkFKTvoDo/h6BITJLFin0Q
	YCbQCUtyLsExilqv5PgRpDABNwRnc3f139jLQLCzUQgJ0wQWOcSf8afRiVfaYBSZU5k=
X-Gm-Gg: AZFdTZcydKQRma7VTIHxq1TPV01P7bToLNbDe/fFvmJbwlUAB+CP7mgc3LjpBy28il5
	sOlCrJI8o8mPzFEjPng/+wPyUD4I6TnqvoKcgSX4D0l0bJmblEaj//Ti7iYwvYMYjkVy4jW23OK
	P/jdcyr6L84vm2ujQvbV8vNwDPaFbxap/TA+jUNnS3aLaSNgCDAqjjR3H5ehcpF9VRFuOULKGiz
	sL+cQ2TlpoKSWi7dJuLP/9sDs2sHXrRl2ZI1e1XFr9Mx3Jw4FjxZmM61B5GUJ4vlJ8bI3700Er3
	2bN8BvQKpm+0RgJe2MeZhqt+ZHOrDd00g/xUN6c5O9e9sU7oXZP7z8KEz4wlxdiWlVINEMocEmA
	Ese0IoM8j1iSba+RayNvdjDAh8N2Xtx0XBYOBSJJtxQeUjqGljBWXSBN+1lux7ZsPywgFnMBu4q
	QJCKo3xoSEztNvfYj1z6tHFkkr3M/gptJurttZq9TYo+xchZXUkTkvRb9ea/JyN/1sxLQbkigkw
	QXz8DgC95PvUjWvx1OKhMJvh2v+34yS5tzv4aGFBkc52WDyrrtWWXIsGQ6gzM3NOYNQAaHP6uIP
	7dDql3i4WxfNehVNZgf/wuWrAnMWJLxEzofv76eLRC6U45PaqQiQs7pu/epR5I8kcQukLBRkCDZ
	xMS/oKOM8hL6D+fGCC8msYpcZhEXPX3asES0=
X-Received: by 2002:a05:6a00:1d89:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e4f8803051mr492891b3a.0.1796754249400;
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Tue,  8 Dec 2026 18:24:03 +0000
Message-ID: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102410_255295_281B5E4D 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm7xx_kcs_probe() currently requests the shared IRQ before masking
core IBF/OBE interrupts, leaves the channel enabled if
kcs_bmc_add_device() fails, and defers shared IRQ release to devres
after npcm7xx_kcs_remove() returns. In addition, both probe and remove
only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
KCSnST state flags, and any buffered byte in KCSnDI behind from the
bootloader or prior binding.

Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
pending input byte from KCSnDI when IBF is set. Call it before
requesting the shared IRQ on probe, and after kcs_bmc_add_device()
failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..23f83832e 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -7,6 +7,7 @@
 #define pr_fmt(fmt) "nuvoton-kcs-bmc: " fmt
 
 #include <linux/atomic.h>
+#include <linux/bits.h>
 #include <linux/errno.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
@@ -25,6 +26,10 @@
 #define KCS1ST		0x0C
 #define KCS2ST		0x1E
 #define KCS3ST		0x30
+#define    KCS_ST_STATE_MASK	GENMASK(7, 6)
+#define    KCS_ST_STATE_ERROR	GENMASK(7, 6)
+#define    KCS_ST_SMS_ATN	BIT(2)
+#define    KCS_ST_IBF		BIT(1)
 
 #define KCS1DO		0x0E
 #define KCS2DO		0x20
@@ -40,10 +45,17 @@
 #define    KCS_CTL_IBFIE	BIT(0)
 #define    KCS_CTL_OBEIE	BIT(1)
 
+#define KCS1IC		0x1A
+#define KCS2IC		0x2C
+#define KCS3IC		0x3E
+#define    KCS_IC_SMIPOL	BIT(6)
+
 #define KCS1IE		0x1C
 #define KCS2IE		0x2E
 #define KCS3IE		0x40
 #define    KCS_IE_IRQE          BIT(0)
+#define    KCS_IE_SCIE          BIT(1)
+#define    KCS_IE_SMIE          BIT(2)
 #define    KCS_IE_HIRQE         BIT(3)
 
 /*
@@ -55,6 +67,7 @@
  * dob: KCS Channel n Data Out Buffer Register (KCSnDO).
  * dib: KCS Channel n Data In Buffer Register (KCSnDI).
  * ctl: KCS Channel n Control Register (KCSnCTL).
+ * ic : KCS Channel n Interrupt Control Register (KCSnIC).
  * ie : KCS Channel n  Interrupt Enable Register (KCSnIE).
  */
 struct npcm7xx_kcs_reg {
@@ -62,6 +75,7 @@ struct npcm7xx_kcs_reg {
 	u32 dob;
 	u32 dib;
 	u32 ctl;
+	u32 ic;
 	u32 ie;
 };
 
@@ -69,14 +83,15 @@ struct npcm7xx_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	const struct npcm7xx_kcs_reg *reg;
 };
 
 static const struct npcm7xx_kcs_reg npcm7xx_kcs_reg_tbl[KCS_CHANNEL_MAX] = {
-	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ie = KCS1IE },
-	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ie = KCS2IE },
-	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ie = KCS3IE },
+	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ic = KCS1IC, .ie = KCS1IE },
+	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ic = KCS2IC, .ie = KCS2IE },
+	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ic = KCS3IC, .ie = KCS3IE },
 };
 
 static inline struct npcm7xx_kcs_bmc *to_npcm7xx_kcs_bmc(struct kcs_bmc_device *kcs_bmc)
@@ -114,12 +129,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
 	WARN(rc != 0, "regmap_update_bits() failed: %d\n", rc);
 }
 
-static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc, bool enable)
+static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc)
 {
 	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 
 	regmap_update_bits(priv->map, priv->reg->ie, KCS_IE_IRQE | KCS_IE_HIRQE,
-			   enable ? KCS_IE_IRQE | KCS_IE_HIRQE : 0);
+			   KCS_IE_IRQE | KCS_IE_HIRQE);
 }
 
 static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask, u8 state)
@@ -135,6 +150,39 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 				   !!(state & KCS_BMC_EVENT_TYPE_IBF) * KCS_CTL_IBFIE);
 }
 
+static void npcm7xx_kcs_hw_quiesce(struct npcm7xx_kcs_bmc *priv)
+{
+	u32 val;
+
+	/* Mask core IBF/OBE interrupts while preserving SCIPOL */
+	regmap_update_bits(priv->map, priv->reg->ctl,
+			   KCS_CTL_IBFIE | KCS_CTL_OBEIE, 0);
+
+	/*
+	 * Clear host interrupt output enables before clearing HSMIE/HSCIE,
+	 * as required by the NPCM KCSnIE programming notes, then clear the
+	 * remaining host control bits (including HIRQE and HSTA).
+	 */
+	regmap_update_bits(priv->map, priv->reg->ie,
+			   KCS_IE_SMIE | KCS_IE_SCIE | KCS_IE_IRQE, 0);
+	regmap_write(priv->map, priv->reg->ie, 0);
+
+	/*
+	 * Keep SMIPOL set while clearing PLMM and direct output latches.
+	 * Avoid RMW because reading SCIB, SMIB, and IRQB returns live levels.
+	 */
+	regmap_write(priv->map, priv->reg->ic, KCS_IC_SMIPOL);
+
+	/* Put channel into ERROR_STATE (0b11) and clear SMS_ATN */
+	regmap_update_bits(priv->map, priv->reg->sts,
+			   KCS_ST_STATE_MASK | KCS_ST_SMS_ATN,
+			   KCS_ST_STATE_ERROR);
+
+	/* Drain any pending input byte to clear IBF */
+	if (!regmap_read(priv->map, priv->reg->sts, &val) && (val & KCS_ST_IBF))
+		regmap_read(priv->map, priv->reg->dib, &val);
+}
+
 static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 {
 	struct kcs_bmc_device *kcs_bmc = arg;
@@ -145,6 +193,7 @@ static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 				  struct platform_device *pdev)
 {
+	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -152,6 +201,7 @@ static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, npcm7xx_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
@@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 
+	npcm7xx_kcs_hw_quiesce(priv);
+
 	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
 	if (rc)
 		return rc;
 
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-	npcm7xx_kcs_enable_channel(kcs_bmc, true);
+	npcm7xx_kcs_enable_channel(kcs_bmc);
 
 	rc = kcs_bmc_add_device(kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		npcm7xx_kcs_hw_quiesce(priv);
+		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 		return rc;
 	}
 
@@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


