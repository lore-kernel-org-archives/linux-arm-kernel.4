Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB38606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mYHHEOe1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9PCSNPu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=; b=mYHHEOe1fUKOcl
	KW2R7TczpB0THDDBoHJdmI8CNCzBT3xM9JdFW11Co0EEvcWVUBbVtSF+BWBGh/DnIM4WLmA1n+tDY
	Nyep6OdOmNAfzGFypW+o2fUqJm5UckoSnm//1DuyHIWqWFM8nfcTQMVRTaRP4CFn+Df6pffj0SpWF
	y6qVFneKgL9jBLfZZ9RRamFgibJRU05IzURJwsLTg4vdgDJ8uhINNKVAGv+j1EXxu6lm6wz23gBdE
	6TV4GbjUAwx2GfLWjBvDXUKjK7msKTfN+IRx5i1It5oOKm4FsFkBRZYv8G9yxzqgGVxz6T5n89M93
	p4yirqxe2F1EGvBIBGwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4D5-00000007Lpz-1bcC;
	Mon, 14 Dec 2026 11:27:15 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cy-00000007LiU-1GZ0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:11 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2307794b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247628; x=1797852428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=;
        b=n9PCSNPu6ttWb3GZd8x7tauYB/yCFmJA7BtCVEER/Y2lBnAE6h9YWrDKwBQqfQrKUA
         QhhqhJdzKCEwvDiODwOf2W2GnenARJeLAWSRf30nwx6R84XDTprzfoz4BQXYEgXHfjWZ
         UCzvk7Tcqw9eZfWAKj57/38U0E4OFZxrSz1d8EyGyv1WLkfKd8BcHkDD+hLLaFoSzv1a
         0KHDbxn0dTVshR99T+hW5QCgvJ34EXpGS13d1PaLveUzuvZ46g9tjeZ7Ky7gnAwOZfs7
         tfQCIx9ioLIZohAYnLZ1ITwlsbB6DMPorCGo4ku7fWuPs6NagcDTZvtzQUnXagCDh75N
         xMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247628; x=1797852428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=;
        b=mNQXBf1r/aKWQwqabxkjtnW6WoTd51gyOdYY0d/hTXSsu7msZCgYMKpqhgbUTLYRiG
         I/tal2KVq9fZjYuaUB8/x/QqbkFnTsq45dbEWjThFZhWYVliuvxxdIi9c7Bug9Jp6koV
         svzq7bvRZzgvtSNjb2lVXjHlpsO9xsWwwJ71JBghCyylT7aTLH4tCEb34ZhjlgkaboiH
         LdpPW698BPtUahnMdKlFt8OlzEyaPj8DbGzQD7cNzQQBx5Tr+u3ZW+HRfvseUobvHD2c
         Z6sjeJeYwZv1vDa+2G83FFU02bQeGnSnxXtG7QtFXVJdRm22LmGaURdiSh3UaFQa5wbZ
         O20w==
X-Forwarded-Encrypted: i=1; AL+hErH+sRPh0Ur/T8eQTHKqV5J5YH1RUPuSVYPOCsvTkqQBzlBjWrhh59YOhsY7KCKPJ0GccwzYtQGKMalTXkGWXn2c@lists.infradead.org
X-Gm-Message-State: AB4q+uFZASk+/Hl8QxhCyWj9I9LHBXyOcfFuoFBi6hvfGyX4BAvNOuBl
	G02LZb6ksysAjoyaVVsvaeJV+t4eOBPg9PMbrVYLHbL/EtSdgfr8h2qS
X-Gm-Gg: AZFdTZcEhr8y8zfFDKjR+4VTZZ4cdc9GEOr0QKempUd2cQWPcfie93TIuLI3UkF9eAS
	uOG4rWtMDSZ4cB2M50VWpPC/iF0Vq6Xly0J0w9zwoq7YjKQvkYrCh2NiN4YOplL5fgEUnnrQLcB
	u32yIhxGasE4L9R8bPeMS0366icmnJx61I29o05F5R6mqYV+tbWJAiLIQrwh7cpRGrWuGT35FZD
	ylShcaX3gLksOq0k6Mk4AEw3Ajw7ohyaGwNNCf0VrDbLN4PUUb/5X4aUhYRrDaP2ok+ZvbTTfFN
	fOJZXdh3fFLHfzyS4QS0dy/DzavCC93VGcSW2FtwXgxisW4CMDdrGf4t0FED0HKrExHDnAfs7xZ
	yKJulzNAb60+w3vxRPEoF0OVmTz7G5H5Ekwqn0SEC8l0sYoxG47pXYhGYnGGLiK29/T4gzHs84k
	3hvw7HlZMkfAOz1tHgLTa9yyXGc+XsRWuaT0hj2NOSMSOzJoIhGlyp9VXzd/2L8wzT4nUNQqut3
	/9Z3SExEwoI2PyEp6qYhwkKxRjRIdqRf8JRvEqMyjizPeYi05M2Sn+i8N4aPTvVJh8CpJpIJd8E
	CrQ5W1VBap1VYqgQSQPHnRkp0WeD1+ENz9K9bRWRNzV6BWCnkuVk4oKz/ADxYoJxZ+HE1cSOFnc
	MOV76UWrqQxDTXDB3JMW/dUStEYF7nCo/0Ge0zhKyDdzA
X-Received: by 2002:a05:6a00:ac05:b0:8b1:e8dc:c88e with SMTP id d2e1a72fcca58-8e9e7ca6707mr4647289b3a.4.1797247627528;
        Mon, 14 Dec 2026 03:27:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:07 -0800 (PST)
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
Subject: [PATCH 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Mon, 14 Dec 2026 18:26:39 +0700
Message-ID: <20261214112640.532744-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032708_453840_1BA74D9A 
X-CRM114-Status: GOOD (  19.16  )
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

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 108 +++++++++++++-----------------
 1 file changed, 46 insertions(+), 62 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index d3f7ecb4ed92..afe779036765 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1408,6 +1408,14 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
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
@@ -1453,14 +1461,6 @@ static int rockchip_sai_probe(struct platform_device *pdev)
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
@@ -1472,75 +1472,60 @@ static int rockchip_sai_probe(struct platform_device *pdev)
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
@@ -1556,7 +1541,6 @@ MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
 static struct platform_driver rockchip_sai_driver = {
 	.probe = rockchip_sai_probe,
-	.remove = rockchip_sai_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_sai_match,
-- 
2.43.0


