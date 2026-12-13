Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A384606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBTFhwLA;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=sToyxQgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=; b=sBTFhwLA8V5DFw
	vpWsTcBo+SlnmjKgvd7iJJx0V2sctYNPFEiFxpXlPR7iecfpM/tHcXwmVdC4++0ML+6vqtPMXyovf
	2lqmCj4mnwYwWc98iUowfy7o0RtQDekwhrv4GQmAzo9vXL63FiWMf6eyH+u2KhfzCcUgqTxkNJQfE
	tYL+dT/oM7rVnsfkMVKs3s4N5xxmpACqPQoKTYFJjoTlGD3gAPp9t7Iclg9IAtvBg8Of5/d2n+Esm
	HOvqizmg1z6jhxBTHrox7y9MP2bu8ldEavwb1YSmklOJb1ErzNIuA5HnROBibLHTmVNDI1LSjxsXC
	spOrkucghWq46h3iZpwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzl-00000003ohU-0fNe;
	Sun, 13 Dec 2026 01:03:21 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzZ-00000003oci-3WzP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:03:11 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f4b1592265so2908035ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123789; x=1797728589; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=sToyxQgh6O2O9rCY8geMdHZrC+pXi4nxvV5cB6XmLSIO8PBoFoGpmZ23QfOHNviu6E
         Tp8KhITNwOs67xfE1O1oz9lNSz5+em/scLCCsr7beEEfuD8+oBxJryJ96c2tK9jeBBZv
         udNkaXDXdqIt26C4CArc+ctqjDwdfqKN21JAX4YKxmr625pA458lfFtzEkGGEclBLDl7
         /WQfZ95xJHqglGd5N+AypQTxGWlbvXbNiyXPSsyNviP2tuDehwxT64NT2adUYy3y9u8W
         3pa1c8wMJqPvaMXKIJXAJNPuKCCPRnR36W9gf9KUas2ab1NLhNUQHTyCSnejuwXaIbGr
         FaDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123789; x=1797728589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=deyEWmozV70xiamnxvJZ7IBqCe5EIMXEwiXXGlu/1poVbYq67e9bCediV64fI2VuVc
         ropz12xz5UB/rBQMs/8aW6BeqLc0HMw9P3DLEXZvbatFzr+bnkdEAwi2YeCQWGiyz/XZ
         RmdprAEV1/fj5Ve9hI3FW5MmNT96wHt0o4/xm+kLy2UC3/MP40lTgnu0+G+IFFxUHVa/
         ULjCW1Bjdb60rwyeDk/A/hnhuj7M3YMN8hZsGBXUQtY+I/DY4rNr53gbHSZjYI8rwpGu
         jESh6OnbEsecdwYAyEp9DsfPBixgz2jCtWtW2M1BU0rZeNTnv9tUXU32EpbRKLbywoUz
         fm2w==
X-Forwarded-Encrypted: i=1; AL+hErGEcoxJ9Qy63Vdz4B/2vsCFYxn/eatr8B0l2djWR0m9zGVKUyQ1rLI5Pv6LCH5GqLF8jNXHdY0DU+3RwChIH0wx@lists.infradead.org
X-Gm-Message-State: AB4q+uHUMZsr+1B2uoXSEh7UaTEkT8KjD3wlWYfxIKH0s+pUTgqb3aQP
	mSLaiI3d3F7PuUxJj1rxeZVj8mIYf8Bx3g3ylelhfBekUmgkjizD9MMOs7QLkbqXUpU=
X-Gm-Gg: AZFdTZfNLCjpHoEoj8MgJ7m5pX8A6jNrT7PG2F0503F0THfOk4PEbAuNqA9qGHVZJwE
	QlpZgmzxSZXXGirQOj7PoDWejr36IRqvTur+70AQcJSfzORz7VPhrkRddyfbwDz6yo3F2VEZJaR
	M+paKzmiB5UiZMk6Cr2u7fw5TGtJSzKUrIrSJCJUelybR4SEOy1EUb3o5J3fEBxEJ1nPnzS4gLU
	cCEBnW9Tv4ADhoFCrxs87I/io5W//0iE3uvI3UoDo2KEwkWzVD7rbILmjeElVxF6Yv7chFp7Tdb
	j/acKyPjEb796H5vp16bUayEXgnDkCHBOTk9/uPzzzOrgNaJnnu15FEfiFLvswHY15LjwYrGrZA
	dSdGWhhlvhCGHLkHOlhP2ocCGVF2FdnZyt4HXGnPwThslocHrvD0rGyzYJ6XMe40ul/zt2v822I
	IQhG4+7C+NQltLeJ0JvyFgB6XnpthpukrCuQRMJsWmNY1/zjNjscSQDse+CxlIxGF69nT1jOMxB
	vFGTCgtlOMqojAB5SZ+KNkCHDhyNmDR2axmOqR7oChc2549iWcbLojScsP6EMF8imL0ljRPzuKe
	Ch1WVt63NHtymAnl4TuuddgwplgpgLNbIEu/mKlNZjR84m0cocetOGPxNNgF12dpERCqzVOsXao
	vZZEIRoZtEsp05w==
X-Received: by 2002:a17:903:184c:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f49f545f2emr20310535ad.38.1797123788886;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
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
Subject: [PATCH v2 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Sun, 13 Dec 2026 01:03:02 +0000
Message-ID: <9247d5537a2511f28b2b0e42d9e9fa544c6dea75.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170309_904336_90536F01 
X-CRM114-Status: GOOD (  17.84  )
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

aspeed_kcs_probe() requests the shared downstream IRQ before configuring
the upstream IRQ and masking IBF/OBE interrupts, so the handler can run
while the interrupt enables are still whatever the bootloader or a
previous kernel left behind. When kcs_bmc_add_device() fails, probe also
returns with the channel still enabled.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, and synchronously delete priv->obe.timer.

aspeed_kcs_irq_mask_update() also arms priv->obe.timer without looking
at priv->obe.remove, so a caller that arrives after teardown can restart
the timer that teardown just stopped. Check the flag under
priv->obe.lock before arming the timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 48 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..0214cfc5f 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -425,8 +425,15 @@ static void aspeed_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 						      !(str & KCS_BMC_STR_OBF), 1, 100, false,
 						      &priv->kcs_bmc, priv->kcs_bmc.ioreg.str);
 			/* Time for the slow path? */
-			if (rc == -ETIMEDOUT)
-				mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+			if (rc == -ETIMEDOUT) {
+				unsigned long flags;
+
+				/* Never re-arm the timer once teardown has stopped it */
+				spin_lock_irqsave(&priv->obe.lock, flags);
+				if (!priv->obe.remove)
+					mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+				spin_unlock_irqrestore(&priv->obe.lock, flags);
+			}
 		} else {
 			timer_delete(&priv->obe.timer);
 		}
@@ -487,6 +494,21 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Make sure it's proper dead */
+	spin_lock_irq(&priv->obe.lock);
+	priv->obe.remove = true;
+	spin_unlock_irq(&priv->obe.lock);
+	timer_delete_sync(&priv->obe.timer);
+}
+
 static const struct kcs_ioreg ast_kcs_bmc_ioregs[KCS_CHANNEL_MAX] = {
 	{ .idr = LPC_IDR1, .odr = LPC_ODR1, .str = LPC_STR1 },
 	{ .idr = LPC_IDR2, .odr = LPC_ODR2, .str = LPC_STR2 },
@@ -611,11 +633,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
-	/* Host to BMC IRQ */
-	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
-	if (rc)
-		return rc;
-
 	/* BMC to Host IRQ */
 	if (have_upstream_irq) {
 		rc = aspeed_kcs_config_upstream_irq(priv, upstream_irq[0], upstream_irq[1]);
@@ -628,11 +645,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, priv);
 
 	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Host to BMC IRQ */
+	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
+	if (rc)
+		return rc;
+
 	aspeed_kcs_enable_channel(kcs_bmc, true);
 
 	rc = kcs_bmc_add_device(&priv->kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		aspeed_kcs_teardown(priv);
 		return rc;
 	}
 
@@ -648,15 +672,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	aspeed_kcs_enable_channel(kcs_bmc, false);
-	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-
-	/* Make sure it's proper dead */
-	spin_lock_irq(&priv->obe.lock);
-	priv->obe.remove = true;
-	spin_unlock_irq(&priv->obe.lock);
-	timer_delete_sync(&priv->obe.timer);
+	aspeed_kcs_teardown(priv);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


