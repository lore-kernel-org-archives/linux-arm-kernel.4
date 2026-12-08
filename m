Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF61606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kY6JoJN3;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=snhAaa3A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=; b=kY6JoJN3P6XdAh
	2rRzwUgCQ7iOWJpjJXHL+eNuHc17ChJveJf3CexJIXqUYPplHOTA+cL4PyIrBRSb5/m6FKdeUXcSF
	YQxRN7WpiDXjcLL5xrFbliYjvFpsvrc1OU7SEu1iRexhmgpShdxcIGz/AUQDG9QPtzDvbzugrP4n3
	dFz2gYrjVu+X8sx28NGxMY4ny21WumSWtQW4as7Ss8SU8meLogMEsR88KoEQj9GK/LkiiSjVwrwwO
	oxKAgOsiZv0fSEdJIucN93ds7wjx/TPCdZ2sT02uqaatzjG+kvi9jJz5KAOaoOBhoTCfmNbgB3ZE0
	7VZmbSTpKc5mfecSIddQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrV-00000009xqZ-1vww;
	Tue, 08 Dec 2026 18:24:31 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrF-00000009xlV-2adR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:11 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so74494b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=snhAaa3AlRUAoBBWHYytxlK4EmC0oY69L4YzY1SJBNitq89bIBUmtD9tdsJH2/lwZd
         JQmfKpKVB1++2UXd0obqSxleLBdqrHkYVJhih5rtM340XInbFhW3LGPOJHiRIOFcwfpJ
         q2zEmzgLyGHpMYjKxD0Q9obDIgyChxn8AgOcCGKllfO7nLuWozM+ewadr/STRjacDPvd
         R4Ej69fmnKlFwZezq83n+QKz7XKPDkKYt1nSgy4C9lOiSehleeS9Jp33cLXa/syBPj/I
         GbLtd6IR3KDGxAcsLD3RAnSKu9/2LXK5d7PCoWaYnXM04LL7M9xkCv+AeRmqEmEXnJ4y
         TM9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=Tg/iCHeUeTtN1PKaSuqPUpp2+wx7FuLLrivuvWRbU4ecx/oRUdmCHb2w0DpEwSpoOF
         2KenALblFny2BQbu8Rpr/Lp4VnjIircO47NaMMjjqVp+1pVA4j4fhUKJJ6yUHffeVjHQ
         f+R4RaXcagA2ZUD56u4ZZACeMbPNGitkBtNhxlF7imh6a/Ts9t/6akZhMwRSZ/5NJfbm
         VKbBBCNdCPubq9bjEHiN3YeeF51JwxHb2S60+uMIkn9+edMre0fezwQyoZT/Ed9UI6kZ
         oyeE9vXQ+UEzNu79rCbsPeeVEp1RwDxzMc5MgFkji0VBVoalTP0TAqzipVhkuJixEUzN
         BP9A==
X-Forwarded-Encrypted: i=1; AL+hErHMBkk0HAswOhxnk03u6CiqqP5EAZYUAR0olCgI05TeilQEZG8CpN9jp41jWMC+jfYicoxrJpSsoC7B8bT85XLd@lists.infradead.org
X-Gm-Message-State: APuU4Z9VXwOvMXPRUfUrhzZtd/Ci6q/APsM2KxohHlAGJ1BxavpKhQ4l
	TeXYXl6e5n3wnlyIFsKfpqcO2wl1iHlMYB8y4dQeIcMIgSOYU9tvhlmvHU9DR6ZqZQM=
X-Gm-Gg: AZFdTZdlXQjOOePkoUO87iQe+VwUw/gFVRTU+JDLhgVqiHTvA58yBul3G9/nZFFJM0v
	oTtXl7bpHi5q6hLlU/8zpwmAEroAwwa64nk9a2I24np76/Ct7Ve4iG1OLIwknu0gJ61KIfn/nrG
	kA5DKEqiLhvJk/gq+WqRI3bGHUCaMMQQ92CKrEgtpiiNouB1cQK/dCHnTv7SdwEjTJcMo4txi5r
	Ecx9qM4MHSWxTgNs3t+0hcQXIl6GwZ5ye7yY24JH4dKcbFIyTckrzmiyQZQ8QUB9eOQTSyMHPeJ
	aCmfW9HEq74xNjg6zkO5+zqZDh+LjTKdEzBQXAhNKwgd3h18qPsCmVEu0bPGzCgBp+pzUk/Fh/n
	BlYdaGWqxpu89C6F0RhpqhBgsUGRxYv2xz+Tr4RAIrlawItK2tDRGoS8u4OgXJx0V0She5wttms
	5EIOaVC+0OmZ3vYbFsJix3WpxR6HK7uPUODuGLvvIQBubTbkIAkfReg+PTqfhnGzGgsAfbByeJf
	Z0mPgwO0ns0zIerbLHaadELtEPdUMYxQC4RIQikakfdzt9WhbB5lyElQYbqg/9GlFAsPXTQyEN3
	Uo11fCqmtsD0edCTgXB3jzjSk2ZcFY+IgxeyWxOdOrWRBbNxbK154+f6frxFaiA+ie5VV0jc40E
	TlvJiCp4Ej8J8YdkH/s7K66SS++UoGXIcUxs=
X-Received: by 2002:a05:6a00:1304:b0:8e2:eb33:2640 with SMTP id d2e1a72fcca58-8e4ff9ca619mr389511b3a.24.1796754248818;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Tue,  8 Dec 2026 18:24:02 +0000
Message-ID: <6235a845b51a6ad99609c984d362dccc5da8822d.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102410_145764_E88A5B72 
X-CRM114-Status: GOOD (  17.95  )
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

aspeed_kcs_probe() currently requests the shared downstream IRQ before
configuring the upstream IRQ and masking IBF/OBE interrupts. It also
returns without disabling the channel, masking interrupts, freeing the
IRQ, or stopping priv->obe.timer when kcs_bmc_add_device() fails, which
can leave the channel enabled or the OBE polling timer racing with
devres teardown.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, release the shared IRQ, and synchronously
delete priv->obe.timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 42 ++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..a1ce4c15e 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -114,6 +114,7 @@ struct aspeed_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	struct {
 		enum aspeed_kcs_irq_mode mode;
@@ -476,6 +477,7 @@ static irqreturn_t aspeed_kcs_irq(int irq, void *arg)
 static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 			struct platform_device *pdev)
 {
+	struct aspeed_kcs_bmc *priv = to_aspeed_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -483,10 +485,28 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, aspeed_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv,
+				struct platform_device *pdev)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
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
@@ -611,11 +631,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
@@ -628,11 +643,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
+		aspeed_kcs_teardown(priv, pdev);
 		return rc;
 	}
 
@@ -648,15 +670,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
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
+	aspeed_kcs_teardown(priv, pdev);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


