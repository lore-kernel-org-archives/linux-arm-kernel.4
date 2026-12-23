Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49226606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXhvyJVG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEk5rE9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=; b=fXhvyJVGXXp7De
	ViEDLtrDs9wTIAscGqrw//3X13BgaCEMOAKQD8LssAS3Ocfw/+4HSATDxsWiEPblU8gdzOVgDZz4z
	g7ZrDa1PQz7P/efyYrwExJyLyUKvxKyGNGE6QsP94ZlbMWf883YiFrFQ5WzvxPgECFoCnbhHuHn03
	JwKxY2Pbwf2CD1w+IJVHXoK2adnfaW77Jy/wSQ5Iq/h8Kd822yvkS7rbjGjQ2ggnWnWnmQTFbZwB7
	W+RRzSrG6rOQ7510fMkQa3oXThcXMJ9DOxGFuPY47iSjgR/baHYGz8I2jny3hsFDkjyBvTb6aKAv/
	RsrVXOwu/3NoecFmtX+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFTB-0000000CX1K-3i9M;
	Wed, 23 Dec 2026 06:05:01 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFT4-0000000CWwy-2Jdd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:04:56 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-585e6c7357fso637033b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005893; x=1798610693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=zEk5rE9RfnOOhqae7tR8MXRty1k/ECWvvna+xfU1/sOdX/wxiL35yCAG7gTtuKE1xI
         c3iKzMVushaHC4gnC9VhlNEi5vGpxPdo1kJc2wP5D7zs0mi/KwqSnWazgJZVuGAKe+UE
         UjFevca4Aet1yKh+IujRGbX4qJDWV31syWMpnAyff1tDDWUKzjijkMfca3o3QntifamM
         Igm9ZEWIkXnhTaZn7324QlRElDnQRA5vMVUllZ6eTO2no2gdrKDeHc2jZK/MUuz10fAf
         AGrptCJSvvFD2NKPoog6LHftj9B565pd9eT4Y4a202oCyxf8Q+pKdk6M1rRm9WM3ku6t
         H1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005893; x=1798610693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=Cxcgv8to6DCCopvjWLIIqcfdWS3CmemZnRtvT+YCT/yOAzoFMPjE8kskh5+q4MXw0a
         UIa5+XkzrTVs+d9NZZKAs8Osho+Zpb0jwJXmtq9D9g4FbWPx5YqbTxUIryPfAII5TmEd
         lD4Ltq6mduRUSgKrkPWXkTR3uW/VtUKtskgPwxLbqz+mHFPTYLrR0NarkDsAXulVT88c
         GROmLAjBYOQqdG/IvCawa/o9DPRj99GhCp0PondxCYeCOQlFpM/GW19Rw4gKyJfa3JSD
         aQPYyWYZcWxpBuN/4xQrk/PXhe5DMyId+A9Ug6CbyMpknGSKjUfft1/xi8yPFrVDIss6
         VcqA==
X-Forwarded-Encrypted: i=1; AL+hErHZHr2Ornb5eO7AfVOetwo3HYhWpImzOpN9m2PM8IQnYOEGn3CCzIB+IdyKPRBq2BqoE/nRyigWFSsMGbc6LxrW@lists.infradead.org
X-Gm-Message-State: AB4q+uFa+D6HhRyonRSSlvDWBRQDSqkt8S+bDNBLpMs3BQk1Fw+5H2oq
	+E/Dtcfl1m5oWgXSfcWlnjUEdSGwJNJeWIYMCiJGWcnEmSQL4r0cr1ve
X-Gm-Gg: AZFdTZcn4XKSRF0A+r4YnNPrSig61YqCSAdSYdJxK22o0I8J2ePlubXwWNd3XsXeSD7
	bhhObnzGZtyiMiNFJ6xnoBCEDwW25SwVjWXiJmcykPZ/9lOLMsfe3NwsUjqBsHVM3Cl+TsBoEqX
	UP3Yt3GYfCIOf5RT1LbPFRZYb47LpERsBJnXSxs/5oSxlO5B7rChSjwhRd5pFERGfRAfWOqQ8Lb
	H2BaTVGc6FvDeRGBIKpJR5MJDDmyWcqm9cBxDYrcllctyGShpXfUiF+zsANVRT5rz+DIcWnYAyo
	RpDXubX0QncBJKjKFc3q61yJYxBZHrm3cd5B7YQoJ8nSN1nRoUjV/Fi2+zQLyw0dy/TX/20V7SC
	ufN+SUZvRFurZWLkApfLSFAhC6HkyY5UKCllHmnkw9u3CTvVkYfSBsbFpk2OuV1eArCopzELa6p
	Wd11N0wUVPCfUr5460X94ZjOuB4syySP/YSq4qZ1dhiNhBNuUjuY9QCcztDmda/dIY74rmqeTRH
	YKtkzNht5jpUjURWcBG7RO+Z3fGOfZjKzYLIAnxjw8xQ3b4hD9R4qb7Xzlq53BCmYuChMHNUsgw
	XwPBqOCU/5F0OA2UrPk6y8mfS/JJ6ZFfv9RQT2Ys0z8fyHUdC8LdVwYha4QnaJQ1G2TWGYHa8qM
	rNKlaVdxISiXoX3PUlPyARhAZFwRqYYXT1Db/VFX/TfiHB9hVWgROdoeaIZVhuO6UyKQRN/4hIr
	T6s/0vniYXi44783R6VRmP7kPrK+lQxLP5ug==
X-Received: by 2002:a05:6808:4f2c:b0:587:5941:b38e with SMTP id 5614622812f47-5899ddc5b87mr4006738b6e.28.1798005893461;
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/3] ALSA: hda: cix-ipbloq: Balance runtime PM on teardown
Date: Wed, 23 Dec 2026 06:04:21 +0000
Message-ID: <20261223060443.2802765-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220455_078169_20592540 
X-CRM114-Status: GOOD (  18.29  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Failed probe leaves runtime PM enabled and can leak a usage reference
and the controller clocks. On remove, freeing the card before
disabling PM leaves callbacks able to access it after teardown, or
leaves the clocks on when a pending suspend is cancelled.

Hold a PM reference and disable callbacks before freeing the card.
Stop codec and IRQ register accesses if resume failed, and release
the IRQ before the controller buffers. Drop the PM reference and
the clocks after ALSA cleanup, releasing clocks only when the
device was powered by runtime PM.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 52 ++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index a57d80e03b5c..f9eeb0fa1416 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -46,15 +46,19 @@ static int cix_ipbloq_hda_dev_disconnect(struct snd_device *device)
 static int cix_ipbloq_hda_dev_free(struct snd_device *device)
 {
 	struct azx *chip = device->device_data;
+	struct hdac_bus *bus = azx_bus(chip);
 
-	if (azx_bus(chip)->chip_init) {
+	if (bus->chip_init) {
 		azx_stop_all_streams(chip);
 		azx_stop_chip(chip);
 	}
 
+	if (bus->irq >= 0)
+		devm_free_irq(chip->card->dev, bus->irq, chip);
+
 	azx_free_stream_pages(chip);
 	azx_free_streams(chip);
-	snd_hdac_bus_exit(azx_bus(chip));
+	snd_hdac_bus_exit(bus);
 
 	return 0;
 }
@@ -231,6 +235,22 @@ static int cix_ipbloq_hda_create(struct cix_ipbloq_hda *hda,
 	return 0;
 }
 
+/* The caller holds a runtime PM usage reference. */
+static void cix_ipbloq_hda_free_card(struct cix_ipbloq_hda *hda)
+{
+	struct device *dev = hda->dev;
+
+	pm_runtime_disable(dev);
+	snd_card_free(hda->chip.card);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(dev)) {
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+		pm_runtime_set_suspended(dev);
+	}
+
+	pm_runtime_put_noidle(dev);
+}
+
 static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 {
 	const unsigned int driver_flags = AZX_DCAPS_PM_RUNTIME;
@@ -281,24 +301,28 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	if (!azx_has_pm_runtime(chip))
 		pm_runtime_forbid(hda->dev);
 
-	err = pm_runtime_resume_and_get(hda->dev);
+	err = pm_runtime_get_sync(hda->dev);
 	if (err < 0) {
-		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_card;
+		dev_err(hda->dev, "runtime resume failed, err = %d\n", err);
+		goto out_disable_pm;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_disable_pm:
+	cix_ipbloq_hda_free_card(hda);
+	return err;
+
 out_free_card:
 	snd_card_free(card);
 
@@ -308,10 +332,20 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
+	struct azx *chip = card->private_data;
+	struct cix_ipbloq_hda *hda;
 
-	snd_card_free(card);
+	hda = container_of(chip, struct cix_ipbloq_hda, chip);
+	if (pm_runtime_get_sync(hda->dev) < 0) {
+		struct hdac_bus *bus = azx_bus(chip);
+
+		/* Leave the registers alone if the controller could not resume. */
+		guard(mutex)(&bus->cmd_mutex);
+		guard(spinlock_irq)(&bus->reg_lock);
+		chip->disabled = 1;
+	}
 
-	pm_runtime_disable(&pdev->dev);
+	cix_ipbloq_hda_free_card(hda);
 }
 
 static void cix_ipbloq_hda_shutdown(struct platform_device *pdev)
-- 
2.56.1


