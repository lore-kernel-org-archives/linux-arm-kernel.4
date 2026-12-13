Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AC4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HsDZNab;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Gezjzp97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=; b=2HsDZNabhD+xp9
	CqlvPkM8OHjGCKiiuK559/VQiFZh8Gafp/alKVQWzQAUr0xiOhjHMpf9ivSx9kaRcp3kaYKIWGsGp
	sjFFkl8+VDnbbpjDOFDqQR/bZ3WEmLgtNU48OInhcQ4M3OJuDBeg7YbNNyoGI5cxLvpEajKvEwjs/
	j3c8GIDzqeZBf271f7ukVwkpRdmInJGtToWx8lgFtncZb/vYQZPmq6nyL/UZeUx7kPAhpIQjJhBOA
	CFF/eybleMzfTYkepgUv6uWnAHxK9O1qB+jfJyG31L4vcCQmNTZbbehCBP6eN86U+TD6bKK2GrG7u
	8TOR9OUG1OLdkh7hxfaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzl-00000003ohk-1aKJ;
	Sun, 13 Dec 2026 01:03:21 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzb-00000003od8-01Hd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:03:12 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce1b586179dso116199a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123790; x=1797728590; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=Gezjzp97adCi4VtuLOITOMueg7jWLeId27cUhsdmgkKm5NUBUITOnx31rwBoyqnf5I
         hIFmcsWrsoa2vy1vutJorsBMAF9/DcQ8u/U69yn2ItYVhY4999orPbZ5pOp+9+g/5dab
         Ejfina0TRH2Du3BzgTWo3XNVLmo90+pdrROXj0eOs4MokMx/JQH+6Zfwrb9i7/T2YWgu
         l4/GpsmG/vTT9bQIzM5tCtW5MOPu7tuDyW2vwJMsb/Yt50dKGH/Nbh9S8EohqDLJTG6E
         JMx0VcMpb9Bv1aak8KDR/E2rt6uh9uA2aMyVE2/yDU+Jso23i5r5Jg/plCU2yIxI8d+g
         JTfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123790; x=1797728590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=BSc7QlebI1WVhoIyNG88f4ll/Q85OaQH5zoSFhtaYrcSmbJSDJyysVhz8JZ2coE9TS
         j/Nc+DQ8NjglPK3XYSkyfgk+6Ze9pnu6ZcWnSvC/ige/KOVEIkUFdY+JDqIqUTAdCHj3
         F2a/kiQGtT6NsL7Y05KqWhNvr2AdpANY8TRdHyVzlvd9eTUCopIJicy5QGhF2jou9LuJ
         JHs6pA/vtNA123RVFFe12Et4I77hi2wLPDSYg9DIb+gZlN6Z4vMWUVM0vhW1D5+iuwmd
         yomZWCA592YSnyhMRLAEasRUakRmNtD42R9b9OXZyX/PP3TLbt2OxvQP8dPDTxs7tJEt
         X/4Q==
X-Forwarded-Encrypted: i=1; AL+hErHAEKmoXfRrPOa4rSp/O1QSjE5ZHMPc4zONs3MxIdn+rkWDdJbr+H+oNMvbmpGwlXYzglVM+9g4/ys8lWJNTweu@lists.infradead.org
X-Gm-Message-State: AB4q+uERpNUcEgKKtkU5YSv2U2pyiLrToRRRIOQaXM0cf011mhHt4hoe
	6ALvVydnrBhStLDFQw+oPqnkFIwT6UCb6qxST8J3N7METiGI2usbvgsKo0gsgBQGcmk=
X-Gm-Gg: AZFdTZeJNPL/vaYV/qMfsn6MAMO/Y9x3GmlAtucVurlMgvv06z7ax/MWPG5kBd1QyAQ
	8cygeAowJ/E/jmshSOOHWg1ShBEVaEezxc5eZLlVBbZ8rjHKuZHqzBlidu43abBHcSekZ3N4Jpd
	cBUfyp7qqSeffQI2b54tZb+UIAj8AVdfzr7KeseJUjDIv4naKcr6hZQ2aYAYWLdpMSAk6s6r18W
	ChMtkFNJo6cthvV6Zan+LZ16flZHJXksHauNbhPQmILohj238h00oa6bFvrjB47brD4Q5KzChUu
	9VP2AFccAthVyRDXI4q5aKVj6WWcm3CsLgsHrQN4D3+Fc5M6s5GddTgMszpGhfhiXAM/1LQ7Y0D
	q0Fw5v7ekYB45177wvhgsWFo+rbIhJV3szP7VOCdqHMqyXNSWQRVMYFvBcouHQejuq61qUq9GAf
	RxCCVmSs9sdsypZPSRHrgbCcMNPuMR5Q5eXivif+vYJf5UFy2LUL2SqnIOmaRFuQEA8La6tJPHe
	Ro9gX2MulgA/fOm+xHL0W699/Ulx91TlsRVU1So8MbL6ATWqknNcZr3cDV4unMBkkj3EKEDomPI
	kZt3PYEMSqsxOLJ3pWa0f38nmDqnOLEWf2KKjzn8K8fN8b3ZrEz3iKauLDDQ5vnGJLMOEcpDX8n
	49mhKFc/snGx+UQj2UU43nvCh1No05NeHqnc=
X-Received: by 2002:a17:903:458e:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f49ace7d4bmr23900975ad.33.1797123790045;
        Sat, 12 Dec 2026 17:03:10 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:09 -0800 (PST)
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
Subject: [PATCH v2 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Sun, 13 Dec 2026 01:03:03 +0000
Message-ID: <9a7ef18eec201c46b44ae4f2911947c06ae14c17.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170311_318359_9C9C093C 
X-CRM114-Status: GOOD (  18.59  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm7xx_kcs_probe() currently requests the shared IRQ before masking
core IBF/OBE interrupts and leaves the channel enabled if
kcs_bmc_add_device() fails. In addition, both probe and remove only
clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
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
failure or kcs_bmc_remove_device() on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 69 ++++++++++++++++++++++++-----
 1 file changed, 59 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..34b5f624b 100644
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
 
@@ -74,9 +88,9 @@ struct npcm7xx_kcs_bmc {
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
@@ -114,12 +128,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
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
@@ -135,6 +149,41 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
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
+	 * Clear PLMM and the direct output latches. Write SMIPOL as 1 rather
+	 * than preserving it: the NPCM7xx and NPCM8xx datasheets say it should
+	 * always be 1, which is also its reset value. Avoid RMW because reading
+	 * SCIB, SMIB, and IRQB returns live levels.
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
@@ -199,16 +248,18 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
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
 		return rc;
 	}
 
@@ -225,9 +276,7 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


