Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391C1606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZpWoJD4/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZDOK2o0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=; b=ZpWoJD4/3U4MUV
	VmEFU0x59dO1GbWqJD2NUYQVnXgVQRiwLI0gVRmMCe6yAkKMmX1esp8T4ohTUWdpB1zR04Yx5DxLy
	bMrETh/zvBdHHCe1NTjrVMDO7d94BGxl1vu4FUiXds1fQGz7U36ALn+/oIGs7eoJDc6n4wbne0g7E
	6MzfggljiajQuvJwFQe7wKWXzVDGN4aTcjusRDOcpQ+EtzWpmL6ciyE6bnHL8NDWJFOqM4ksoAek3
	iqjBYn3iDltM9DbpzfKTJFYkGmxcg7ZGTL3/lLxUQ7bDihW/pSpwNJkBfNW9XfwZQRlMxYXk3R2v8
	z/1S1GP8tH+2cqzSxofQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCc-0000000AOck-09ir;
	Tue, 15 Dec 2026 12:00:18 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCU-0000000AOVi-1yFC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:12 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0634667aaso5994315ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336009; x=1797940809; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=;
        b=DZDOK2o0cWRzWCjwOWljUrrAi12cRjxHvHfm2ZZUcv4W91H3Ee0osuq/O0Cjlhb7WA
         Hr+0LjSeQ0ls0SwWyLh/8HeZRqx+877rgO/vGsgisR/f+8uyAvAo6E6SsUaKH08T6DC+
         AhNfaozZY7KB2xq/hvTQQkabd0Qckquxb3uqMRKCBnyJ5YE5yuyfsLUUSNI4eX1pMXxS
         uuSSHWvgqAKs5EJ9prk0CWbbwJ+rBRxiQvilSZGqAx7opOfw6JI3VqWixy8QmFX3ZmG+
         MHnN+mlPp8EjdmM/+pEa2PwSVRy5ic38DvrOIuGJYrnsmr3bO60EM0VbwmixhhH25Yv1
         njDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336009; x=1797940809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=;
        b=fZGVHvkVsAG+w6es52fpvQ/wFKOZoI3IPGjac4L4p9U53PBcJyepZd9ulTvdWUywTd
         2DQnxiNs8uZLA/eunXPQNEEM0/an3Dehu9+QNFyCo8d0SL41Pej6GZqLqBqWESl2PbeB
         MDOnAQgXl7tiZfuFm3GBMYvQANNK1+Iz/OYFATqyzGKH9e942RF0yCtKF1Hz+G2KJ2r2
         Nvb3UvLiEA+GU4a74DsTkDB2d8xPXe28obeliPWCwEDAbwBiWCo7ybSQgaB7jkwYZACn
         mXds4nv7KPPKPvvcE0ii361WziurCuh/s4JnJjNgw82WcwLdFkuzVV1MH+FB6lFRR0Ee
         focQ==
X-Forwarded-Encrypted: i=1; AL+hErFAezXTbhipDUL6CqYVyVX70OyesqrMpHZd7lLvUHlUDYZlesvHHHBBA6A4+M2jTXFfsy7cXtCVX2BUnSPamfyK@lists.infradead.org
X-Gm-Message-State: AB4q+uHcNug1VfwSNtJaJBMSZiv1VmKRpgmvkotAcKu15uCJXAPybGIp
	jIMIod3ir9LWkA2u4WmNPxZSPEG1g8JMgX8qW939hAbO/j9HVnzsMx4e
X-Gm-Gg: AZFdTZdvNMnB2pcpVjQD5vDT0WfUPgsP1bRxSqud7/aD7D6HKbDy/Du5DzRfCQRmQzt
	1b24xr8Qdy+ITUGxkF39JnQvmtn+yqNxiPpThFmc5nO8O1H3rmMt7m0bwLqxfSSQkJG4RTTnnb/
	7//1w+9M/MbHtmk7OGRdk4SGwJrkCn4UzzGMPpFo6YayDwM5cT5uDuaYtngjcq9FgYsyHmB2l7A
	wyO6ycGdOzOfSeQHnlbS/ZiUO+DECeRbwRnFldD6Ztf1bXeSmgYjw7rWexOZwrKPoEwnHRMWvpU
	VGbT34KbkZumccqFfjUaXVKDbQhXvdFAAAwiECFyFcdFa2Y+pLQmj9TlEeUQzJKPjNCwBmfWIet
	EkNupWvWaY18IHaao3YtFp665bAvRVqX1bsb3AKKESG+IpCF/VlMbmuccOetcl5z/rvUiR888wf
	lP5xJ5dXCiHK5EEcasILot16Umk1llzMKNX+ytWgrrvG1P+swIIwQ2OnF16gTwM1PL+Pf1zcdqc
	L55I3htlxgqVk3IqDX92KPM2GnxqFIgNkdrdQfYLEVeHRsSaGJtzNvaldCL5DfmdSU4NuuzM2P+
	4M356smizPU2l7tjfR/qxOVNN6zcjBLR+nqHMk9/nb3p8YEDtl9pI9zkZBws1qNSBdBlS/3yU+V
	gtVpok6FIj+4pDV5x5i293RGu6qBSRkvOc0kZM7a35I+wEvo5VAOLCdRQ1PwjJyFUsQ==
X-Received: by 2002:a17:902:d48f:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f50414ba78mr14992615ad.24.1797336009391;
        Tue, 15 Dec 2026 04:00:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:09 -0800 (PST)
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
Subject: [PATCH v2 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Tue, 15 Dec 2026 18:59:44 +0700
Message-ID: <20261215115945.207942-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040010_509196_64C2E515 
X-CRM114-Status: GOOD (  19.64  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

Enable runtime PM earlier in rockchip_sai_probe() and handle suspend
via a devm action to avoid manual clock and runtime PM accounting on
probe error paths and unbind.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 109 +++++++++++++-----------------
 1 file changed, 47 insertions(+), 62 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 5ed6eabdb070..3fcb8cfa51e8 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1416,6 +1416,14 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
+static void rockchip_sai_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		rockchip_sai_runtime_suspend(dev);
+}
+
 static int rockchip_sai_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1461,14 +1469,6 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 	irq = platform_get_irq_optional(pdev, 0);
 	if (irq == -EPROBE_DEFER)
 		return irq;
-	if (irq > 0) {
-		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
-				       IRQF_SHARED, node->name, sai);
-		if (ret)
-			return ret;
-	} else {
-		dev_dbg(&pdev->dev, "Asked for an IRQ but got %d\n", irq);
-	}
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
 	if (IS_ERR(sai->mclk))
@@ -1480,75 +1480,61 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sai->hclk),
 				     "Failed to get hclk\n");
 
-	/*
-	 * hclk is only needed until runtime PM takes over below, so it is
-	 * enabled by hand and not with devm_clk_get_enabled().
-	 */
-	ret = clk_prepare_enable(sai->hclk);
+	ret = devm_add_action(&pdev->dev, rockchip_sai_runtime_suspend_action,
+			      &pdev->dev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to enable hclk\n");
+		return ret;
+
+	pm_runtime_use_autosuspend(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = rockchip_sai_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_sai_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_read(sai->regmap, SAI_VERSION, &sai->version);
 
 	ret = rockchip_sai_init_dai(sai, res, &dai);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
 	}
 
 	ret = rockchip_sai_parse_paths(sai, node);
-	if (ret)
-		goto err_disable_hclk;
-
-	/*
-	 * From here on, all register accesses need to be wrapped in
-	 * pm_runtime_get_sync/pm_runtime_put calls
-	 *
-	 * NB: we don't rely on _resume_and_get in case of !CONFIG_PM
-	 */
-	ret = rockchip_sai_runtime_resume(&pdev->dev);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return ret;
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_get_noresume(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	if (irq > 0) {
+		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
+				       IRQF_SHARED, node->name, sai);
+		if (ret) {
+			pm_runtime_put_noidle(&pdev->dev);
+			return ret;
+		}
+	}
+
+	pm_runtime_put_sync(&pdev->dev);
 
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_runtime_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_sai_component,
-					      dai, 1);
-	if (ret)
-		goto err_runtime_suspend;
-
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_put(&pdev->dev);
-
-	clk_disable_unprepare(sai->hclk);
-
-	return 0;
-
-err_runtime_suspend:
-	if (IS_ENABLED(CONFIG_PM))
-		pm_runtime_put_sync(&pdev->dev);
-	else
-		rockchip_sai_runtime_suspend(&pdev->dev);
-err_disable_hclk:
-	clk_disable_unprepare(sai->hclk);
-
-	return ret;
-}
-
-static void rockchip_sai_remove(struct platform_device *pdev)
-{
-#ifndef CONFIG_PM
-	rockchip_sai_runtime_suspend(&pdev->dev);
-#endif
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_sai_component,
+					       dai, 1);
 }
 
 static const struct dev_pm_ops rockchip_sai_pm_ops = {
@@ -1564,7 +1550,6 @@ MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
 static struct platform_driver rockchip_sai_driver = {
 	.probe = rockchip_sai_probe,
-	.remove = rockchip_sai_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_sai_match,
-- 
2.43.0


