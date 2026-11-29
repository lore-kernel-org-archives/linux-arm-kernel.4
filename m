Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3573D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZhIds6e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdmfzONp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=; b=oZhIds6e+dZSicgSX5isCeuaIX
	Y6AJ8NLWr8Tgp9nti7PxsgudKOWIf5Gz6auIKQRw79jKt9GTXhTJtCZkTWexwPP97SZM17eHOfam6
	caTT5jOxjPIFgAtfh1WKA4J1eGUtRMBIxfU1N3Eb1laU4oYNqJqaVXan72CqgTiOoV3Y2TR2dH/nZ
	t1utHkVp34kdtwwDyFz34lJZIiTOEX6VxcfTzi3O/LiCccmHLt0fFJ5xBGjrACQFBw5hYebaiQn/p
	C6VSYNRNQXqNJXKsFYiTK9Eebj6xD40gM8Mw64DqpvovH0v7+mIfHmQ5HqqgPLmJOgXUCKl67S5be
	dJft5uSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdq-00000002OjN-1PY5;
	Sun, 29 Nov 2026 19:32:54 +0000
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdl-00000002Og4-0sIm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:32:52 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3acef9307c7so79159851fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980767; x=1796585567; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=DdmfzONpBbLp/o2ChTT+Hmb0XgNA4yeS7c3pqA6AnBLj++j1+i2Tvv/YBRiFmiHj3D
         XzbdIknzl9thwlIKT/AaS0cHnF3HBSquijYHFwwSUiNrPvBEjOZSV9PB5paBE8vvOjgc
         vTDfgj9ND0qT0DJCygiwtd0IwDHuj13Ohrlcp1i/wrkNrjwriLh6HzxeSDk/ac6hh2DE
         zJcKT66DlrwBthBguNjVj8Cn/C0Nhq5t26BByNsVEkCi/LxFVinOoPnzuSEnGDpbl6S8
         RkCXQ5NEaeJ0yVBzg6O6IyFt7Txe07EgF/aPvisSgtc8K71yJlgHhBBQhlD5nEyLd53l
         2YMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980767; x=1796585567;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=hIKWqQ2wzqxU1zXZSW1fDUyyFzfUunwrx4zk99dzK0HyLTqS5e/nhdcWbBCYaVg4vE
         NGmb/BlAxdp/+3/wr8YLD01pAI63guoNjDsriFKg1CmW7JPVwe9mhCvpWPPm230Ok9fS
         7tC0mJhe/kOnB46VCyIOXkNj2vyyeQx09gwQ1rpgaVLnviL2EnZBpK/PSz3OahIYMnrQ
         7xxETTly7gy1OfWfXLc9lNbjCO/urt+COXK25FF3uIArrVChdsT5O+KZNTGesB+i31Ka
         AgDgSR5ZmvmvXMaU/zfqznwvFnTRy8RQ7EKl+fYe/v4Bj4scAkFj6hzs3aT3nkbyx+NA
         T+zQ==
X-Forwarded-Encrypted: i=1; AL+hErESQov/k2NwQ0YbJLbklI293KbWIThwHQGRRsr7+FW+QbVaBeZBRLofLCVAdXKsJEeNieB6ak5dsj9PEJrUWO6y@lists.infradead.org
X-Gm-Message-State: APuU4Z+8fXz1VsYRX5sSJx9/K5vJxayJprGWsXl5E/jShE5CmE/2ZIy7
	hdRe7VuE0UUBVAlQ9bgHf3sOXncA6f0YU4Ri40s0xz2rPxcs3ff4b+tD
X-Gm-Gg: AZFdTZcI407WDJOWKJFvCfSQYJu0y4AzyNCjQh5gOajNUEqTtg9o5CAoUFiWAvO77Ws
	Endp1x6n7n8ogQMFJr5L6CaBAqrnnGfnmRujOEk9RCOtmXVyyiK6+H3jAe9nol0JARO7gY27hLi
	xvIpV5mI4F7E6DE6LXMh228UFXSdIt05hINqJGMNIsQyQcKJx4LoTtt/s0PckcR0W5IadM8MURg
	1jK11TkSgAdGPgm4jBxIWX+QHLK0+Bl2hdNrQ1xG9sP66h/xf2XU3SdmV20/T2ALpneKL1+6B3b
	/wf3x5F0xwzYMsGoZTbRP1Yejujk2DLoXDQ7WtonBNo8razHVIV40xOrsd550OvrT8NxTCR7JTT
	EIKv4PVXISz+vKw1fU6rWXjBWF5okgcv96EDjDtyEu7ZqekjTz27YHuiim5lS659T0e1NLQ6TND
	YEVOo4Bg/7QHcYZlW2hbClmMI1Zd5ICw43jb2JZh6PlLY2tT2tG2iYReHSCEMNQ/rouCNvd8w5q
	f1xmQnGAC15oaiAVMVgCbA9kuQahujKvpQPwRfoBFW+k1Ip79yYY+KjJ/MZtnR3zkLyION0OfDX
	ImnLHbbiCyWsmVHtUTRqrRMXArmRrw==
X-Received: by 2002:a05:6512:3983:b0:5c1:5704:e088 with SMTP id 2adb3069b0e04-5c1bc80e60dmr9769204e87.47.1795980766927;
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113251_012212_3230BCE0 
X-CRM114-Status: GOOD (  14.59  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT8196 variant can fail to prepare the EB clock if its provider is
removed after lookup and no managed device link serializes removal
with probe. mtk_mfg_mt8196_init() ignores the error and reads the
revision register without acquiring a clock reference. If the read
returns, the unmatched release can trigger the clock framework's
already-disabled and already-unprepared warnings when the respective
counts are zero. Variant initialization then reports success.

Return the clock error before reading the revision register. The
existing dev_err_probe() path reports and propagates the error. After
a successful clock enable, release the temporary clock reference after the
read.

Static review verified the error
and success paths, and the driver object built with arm64 defconfig.
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 093f8fac2a2cd..a52e71b3912af 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_regulators[] = {
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;
-- 
2.34.1

