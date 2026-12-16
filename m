Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CE6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZ9v3lim;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpkglF9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=; b=zZ9v3limEq1cIB
	dI47tef5G9y1SYzJcFKuoV9zCB0wzc6yewPoZvx+U/lEt0Xq5hkZpqrG7k4cq0XlM8eqdt0mCo9My
	AOHE5uE6k0Et/T9iiTgwyO5fQ2h1aoN3JsCrwJ/M/Bd/Mbn7DgvGbiKXfMBRPfki3s2UETKj9dgC+
	LTVHDr4pdqL4QJv1nlUa9mqOIJnemirb/DbsEKBTzBzf+7bjxNI+NsFN69AgCMrAqafMo+OZH+eyV
	EpXFRhPPoXO1LVPuWeQQsQE9BBm3I9hI0tQwkciSNpZ384kqPr+pSi8pea+/JIg5pcR7+2EniNE/e
	OzIQWIQuIK3VFJ+GpT5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngI-0000000Dctf-2PXi;
	Wed, 16 Dec 2026 12:00:26 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngE-0000000Dcru-0DUt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:00:24 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso859516b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 04:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422421; x=1798027221; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=VpkglF9B9BtuTJSSgH+XozXhL+Fth16xxmslTBy4aFvqQCHQkiHtPSlYPMg+Lxat7t
         vMAzBvI34ZVNtxPVKvToeSS10jy/6SRg21CeC8JHyQwpplaEsFmh75BvK4id3VUwqt1p
         VCHbg4y0XiGgT7kMSr5bM2dmKZUX4NfOBWu+MvtbUuUdKL9Wg745zxmWQRhx9PiJcNRp
         3hkwT47cAPXltO/uAtPzcT6YaCWzGjI8KAPXFWIC05+vw9ZvNguMf6KgZ4ekfNQs1Pxl
         myQw2rAH1Qqkun5VpXBS0oZpJkk8644RghdGATdMAc2QPSnj1I5HOHgl/Jx+vcK4rVPA
         5YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422421; x=1798027221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=rlg6qi6ChYKO50WXNTo0wpHZEJESAx7p/T1r71JXillQs40E7U+CHF7z9oyvbEGuFF
         wgldRb3O2PCLJfu9XS/CrMHmoTyHZX8RnVNd7aIo6uo8aa9eYjp3g8uslhYho7kevSiK
         Th01mVOo3XehHETsPRQH+V9W+RmSooHKJNcThT2gxvhNJgVDEH1gKfruJPgc1hSQpb9h
         eZcP8UOLFSaECDiZTAnOLzKN46UvmJd1/vMmhB+oU+Wwse3ZYuLC7x0siruiiQIQOKpp
         bMqx/i2ocQj9XhPnGn0vc+XNKTeVRoVHD83Ij9ODh1/NhtYLkPzArZe0AOQdUtiBAf+H
         yy8w==
X-Forwarded-Encrypted: i=1; AL+hErGcDgV5T2bCUqg8y4DpA8EP21sQut6NiEBCHgBRE0umLZ7DP8oMsPkaJkmu4GXMzCFlocYv5mbcDjNZstIsSiNJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHZR5HIBeRF6tkALCydLMSbVAvbiWGSxok7xMmsr21VLVPdmlw+
	xxssAmKNS6XhcQUfXvwGh2kvHmea+hBpTCa/tmcaN3mq5BB6yMQGKU2c
X-Gm-Gg: AZFdTZdvVr37wgpJYLDxsJ4bzSgTNm7uGh0q2HwIJCmAq71wVzVnOVysN7shb3sHfRj
	2PxCchNWECgvh/msf4T4X2brX1pgxfC5HHII45HIIlGWsJj8tUthSTJcG4gjWNs6ViwbSQWtUZR
	cXy0cxRZJcykqtYK/peiWNw0P+pKVWNKgv1HTfZ2+Ug+kABnKs+hT3tsg+Qn+zn7gkrouJUALLa
	Aq+tgivnfRZMwST8yjij46uAavP+7QS9wr515pI8Rr1cqONIcFaBbXdQg8yi5fLO+RBBCOVBMWM
	Ch3/OJXseC7OBqQqMrlwi46Pn/xL0aEN1rRFWhTIiKeIQ6+YoJni0Woz3pmPLYLc3+rL4CuY50D
	Ge1/pX03JDW60B47GqOybQDEXfGRwzEZ6tp4OZ7CDgrUeD2TJQFfobWWEuGDvLF5uvJXRIHtNax
	HMCGocrngosobp6cT/HLkK6e09TtgvGBOKVhfsw1o5HYQk/3/a7+QyqH6BNRPHBeHCqLvysRZH4
	wuKQB8OTL7vXpoSExpLicSQyOWsta0KtsMKG0LGTM1Q0zbGovbEysJbVI4/NW1xR2A0oSJOKdJX
	5OCQQdV1dwk1Fp4inxEECaYoOPeFNQZ1R9Gd9c6hhkb9T+GAN3W190e/da086APGl9mdPTVDh17
	RS4ctBrYrXMTMMOW0aM5evcQ1EHXaWmvDNHDv2+wD/qKoukB/3GiLiLJ3U2LJJoYtpvqeY1YVOf
	q8OFSxkFM3V2s1y2jsKpcyLG7hSKE=
X-Received: by 2002:a17:90b:1b10:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b946066c80mr1825975a91.58.1797422421015;
        Wed, 16 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:20 -0800 (PST)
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
Subject: [PATCH v3 1/2] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Wed, 16 Dec 2026 18:59:49 +0700
Message-Id: <20261216115950.999-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040022_111573_CD56D378 
X-CRM114-Status: GOOD (  19.20  )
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
 - Restore the pm_runtime_use_autosuspend() call.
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


