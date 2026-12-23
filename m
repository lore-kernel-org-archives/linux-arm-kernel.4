Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8D3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ML5uceL0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AL2RghE8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydtmK3a+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=; b=ML5uceL0jPpBok
	602VmwUM+YQGZ/bRXTkU4hAwl9/t7pdgzzkCVUCWgSLaFpUDzJmrmT03C6PkCa4gD5eRwF+MrstJt
	PtwgbsHeW+K5ElimDT+qpUP/QxAM5/4oC1VXHC2BbTRaLkCNRGdOz3F+itifccwKEnBATi5pRXTvr
	4WBnBSmHF7feDKBuFWOoYF/YOtOoJw26U/TIFOHDbPz62VyQOEdSvICyZb42ues/PyAcwri1f5lJw
	Ay9Imu/vbM5n2T3WXM34z4mvqj/npSdevQBcnFXvUEjkARovUilmQ+SYc18WdS2dwN2z/qaWNaX7u
	5J6R3plNIKvYMlTwPEZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpt-0000000DNva-02q0;
	Wed, 23 Dec 2026 12:52:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpU-0000000DNiC-0DWw
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:52:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=; b=AL2RghE8QgCL72fLxZ8lazWjPR
	+qJEA4x/qj/NHqSL0obux+BVekjKwgkaD3GzNpDYYeXxccJ/uVxzZBQ6s0QRC5YP0Ve8G5n2OslGq
	+Uvcj3ZNsdstK7BBcJFxnjOI991TIzeVNp+FB+Iculv0y/gN3lyasA8wvFzgICgR57Pf2jZXIbNgx
	HPY7Ss2K/8gVPNtu1EAM4QXopmD/ik0s3G989WTZpg4AzoKieGe2TjXjQznNSajdErHh+uNnqFilr
	psHsz/gQI7qe4W2yeeaI6lyE99jCz7G/YfpP4ujX7ch2B53fOFIR6NQJyu/trl8H3b1JjbeF0lPoj
	98WZ8jRw==;
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpQ-0000000CEzT-0Tl0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:26 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1130445a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030342; x=1798635142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=ydtmK3a+JGlUUWV38t5lGjy0GrgJo5TWaOUlnThBpjXGnOUpQYQNm2N5/8vGxPaBXH
         mEWX2+FAscJMrikq6SaHjbcA3SdLPtz0xbV3Heh9TUKZ9v/zyhhKFxQEmMT8KSnxLAlA
         Nxn/4724kR+VixJjb7pBRmTCwjz891Yp4Sd/s4omylNnTAj1UrrRiPGPu3Jm3XYOv50F
         Y9SPgB7a5LKqeehKdTRTMubpMKZyp/JSNmlpNKGIEyc0r1HBzWnkp99T1tBIuMpxkxxm
         3DX/KVdlWgSfnqZrv1elrSLZq6455uFr16WmeI3SmhLTVjWIhIGPGT16c2torWcMU4nE
         Eo9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030342; x=1798635142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=XehO+98ePgIOCdvDnXm4YZR5Yqwo/Nr36xn8PXSq/9HJCqrEg2m6uxP1p76WS6ifT6
         yEZ6rHfqfGZJEmi6rDYKbfD2ZSp5bgml2xeid8dFM2uCq00twk3Jb0gsGkpMNjVXwzVm
         NzppYxEPoih0htWLunTicucQSbKWXKScCXj0v1MZQ80oTjRrF7eXsdQN9sJ1YL9TvtVL
         OZX8RuqwwkgfSqCNZmsNAKpXcByK2NSGPQreH23gOODEnu9JQTK0Wy8NzL7ah+KIqWBE
         uZen/XLah2v4eueY5h1KVMNwtY2VYacAZrIr+qvIix9Agdceyw8mqZoPLSFcavNtg+t/
         ReUg==
X-Forwarded-Encrypted: i=1; AL+hErFCBcKIAcDCWsFGkqrz5MKeu3J0qrNpMWmFHIgfRykAEFn1PDo0wIvS+LfWU3G+mGl0fVAyTUaCBwINKQxEg0z0@lists.infradead.org
X-Gm-Message-State: AB4q+uEi0QdNWNcVkvqcq3eIgjEkzpeJegfiRNQClSL3gSP+ri6hu2Tx
	6nux1WYdVoGbpOyXJg5P8B9kHWbMq+/F6BFma1tPJSx+XtcCcvBCet6T
X-Gm-Gg: AZFdTZeO/w7PDbJE5mCtBIVczTGVOtXm8YpfpyBPWPSMFj4rm7t3peckGVq9d7Bg2Xw
	9sQkVIBtYk7PW2ra6AeZ7sqOqskB3maGGQ+vkSTk///TPoynUo+7JHMIHTcKz2g13QWblNZGvaz
	GHWGpGvvhsIo8vG5CNWyC9AwdiNIqfQ3ulXp9uqbOv531LTNNW2BzNgDLV+rHeVxwDmeKBFYeaU
	mk0IfytPjGBaM0nQwVBm97XuZ3keNQzDx6x1t943J2C5fIqC1PsOLMi/iOxXEnrMQxCiID8rduk
	UGEdX7W374mAdVIrTtAC3tmPV5gJUEafofU215gpYTB8wCE/DKZn8eFtzCWZO8OrgqgyA6HU6dZ
	rQvTROLo1AzU/WZ6v1GglLtY8r8VuxKhfMeEaq/axaHjfiFgjs0cADnpCDlS8cBeJFjPIWtAij6
	YaPNNIe5eH1Ne6g835suF2EyAiF5BedYrtwh8L42DK7mq3YJPFA3oOzGDii1+DvXLM3uOGPehD1
	Tr/ryG6A1bXvMck34Wg3CCxyQX0TMYKnvd/ICanSsRC3SABLasgfaRACQTN4W+ZYPVSvd4QJwjx
	eHbmt+s5pt10629vQ64ume0OXUFWUVl4Mtsqi6gisbQwKHnBw0bQPbliqPjuaI7x/0xtRtcqFxC
	JjMWpajuwvUlC8VeMK7cDA60717bkPLM1e5WULLmpn5aT7ed6g4/s4uUjGCgQnvIto97CH30P5c
	Wj5nKW+Yvxe+dMoC9ZuBkQuGLxRA==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr4780581a91.67.1798030341869;
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks
Date: Wed, 23 Dec 2026 19:52:01 +0700
Message-Id: <20261223125201.4888-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125224_489669_4CE96BC5 
X-CRM114-Status: GOOD (  19.55  )
X-Spam-Score: -0.2 (/)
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

From: bui duc phuc <phucduc.bui@gmail.com>

The driver currently enables the clocks manually during probe and
then marks the device active before enabling runtime PM.

Use devm_pm_runtime_enable() and a devm action to manage runtime PM
and clock cleanup. Keep the device active while initializing the
hardware registers, then suspend it before registering the PCM and
DAI component. This also eliminates the driver's remove() callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 71 ++++++++++++---------------
 1 file changed, 32 insertions(+), 39 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 270a72da804d..201db44defe4 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -1288,6 +1288,14 @@ static int rockchip_i2s_tdm_rx_path_prepare(struct rk_i2s_tdm_dev *i2s_tdm,
 	return rockchip_i2s_tdm_path_prepare(i2s_tdm, np, 1);
 }
 
+static void i2s_tdm_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		i2s_tdm_runtime_suspend(dev);
+}
+
 static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1396,20 +1404,27 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(&pdev->dev, i2s_tdm);
 
-	ret = clk_prepare_enable(i2s_tdm->hclk);
-	if (ret) {
-		return dev_err_probe(i2s_tdm->dev, ret,
-				     "Failed to enable clock hclk\n");
-	}
+	ret = devm_add_action(&pdev->dev, i2s_tdm_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
 
-	ret = i2s_tdm_prepare_enable_mclk(i2s_tdm);
-	if (ret) {
-		dev_err_probe(i2s_tdm->dev, ret, "Failed to enable one or more mclks\n");
-		goto err_disable_hclk;
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = i2s_tdm_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   i2s_tdm_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_update_bits(i2s_tdm->regmap, I2S_DMACR, I2S_DMACR_TDL_MASK,
 			   I2S_DMACR_TDL(16));
@@ -1421,6 +1436,8 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	if (i2s_tdm->soc_data && i2s_tdm->soc_data->init)
 		i2s_tdm->soc_data->init(&pdev->dev, res->start);
 
+	pm_runtime_put_sync(&pdev->dev);
+
 	/*
 	 * Register the PCM before the DAI: adding the DAI component can bind a
 	 * waiting card right away, and the card must find the PCM component
@@ -1428,34 +1445,11 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	 */
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_i2s_tdm_component,
-					      i2s_tdm->dai, 1);
-	if (ret)
-		goto err_suspend;
-
-	return 0;
-
-err_suspend:
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-	return ret;
-
-err_disable_hclk:
-	clk_disable_unprepare(i2s_tdm->hclk);
-
-	return ret;
-}
-
-static void rockchip_i2s_tdm_remove(struct platform_device *pdev)
-{
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_i2s_tdm_component,
+					       i2s_tdm->dai, 1);
 }
 
 static int rockchip_i2s_tdm_suspend(struct device *dev)
@@ -1488,7 +1482,6 @@ static const struct dev_pm_ops rockchip_i2s_tdm_pm_ops = {
 
 static struct platform_driver rockchip_i2s_tdm_driver = {
 	.probe = rockchip_i2s_tdm_probe,
-	.remove = rockchip_i2s_tdm_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_i2s_tdm_match,
-- 
2.43.0


